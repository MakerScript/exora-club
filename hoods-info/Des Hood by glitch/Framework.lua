-- Script Path: game:GetService("Players").bearcomradio2.PlayerGui.Framework
-- Took 1.54s to decompile.
-- Executor: Madium (2.0.0)

do
    local ContextActionService = game:GetService("ContextActionService")
    local MarketplaceService = game:GetService("MarketplaceService")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local UserInputService = game:GetService("UserInputService")
    local TweenService = game:GetService("TweenService")
    local GroupService = game:GetService("GroupService")
    game:GetService("TextService")
    local StarterGui = game:GetService("StarterGui")
    local RunService = game:GetService("RunService")
    local Lighting = game:GetService("Lighting")
    local Players = game:GetService("Players")
    local HttpService = game:GetService("HttpService")
    local Debris = game:GetService("Debris")
    local MainGameEvent = ReplicatedStorage.GameRemotes.MainGameEvent
    local CurrentCamera = workspace.CurrentCamera
    local LocalPlayer = Players.LocalPlayer
    local Character = LocalPlayer.Character
    local _ = Players.LocalPlayer
    StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)
    local MainScreenGui = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("MainScreenGui")
    local BodyEffects = Character:WaitForChild("BodyEffects")
    local mouse = LocalPlayer:GetMouse()
    Character:WaitForChild("Humanoid")
    Character:WaitForChild("FULLY_LOADED_CHAR", math.huge)
    local MainModule_m = require(ReplicatedStorage.MainModule)
    local Info_m = require(ReplicatedStorage.Info)
    local GunHandler_m = require(ReplicatedStorage.Modules.GunHandler)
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
    LocalPlayer.CameraMaxZoomDistance = 25
    BorderColor = {
        Color3.new(1, 0.690196, 0.882353),
        ColorSequence.new(Color3.new(1, 0.690196, 0.882353), Color3.new(1, 0.929412, 0.964706))
    }
    MainScreenGui.Enabled = true

    if _G.GUN_COMBAT_TOGGLE == nil then
        _G.GUN_COMBAT_TOGGLE = false
    end

    _G.Reduce_Lag = false
    _G.WalletDropConnections = false
    _G.AutoSprint = _G.AutoSprint or false
    local UpdateServerList = ReplicatedStorage:FindFirstChild("UpdateServerList")
    local JoinServer = ReplicatedStorage:FindFirstChild("JoinServer")
    local ScrollingFrame = MainScreenGui:FindFirstChild("ServerVCJoin"):FindFirstChild(
        "ScrollingFrame"
    )
    local Template = ScrollingFrame:FindFirstChild("Template")
    Template.Visible = false
    UpdateServerList.OnClientEvent:Connect(function(arguments) -- line: 57
        -- upvalues:
        --  [1] ScrollingFrame (copy)
        --  [2] Template (copy)
        --  [3] JoinServer (copy)

        for _, child in ipairs(ScrollingFrame:GetChildren()) do
            if child:IsA("Frame") and child ~= Template then
                child:Destroy()
            end
        end

        for _, val in ipairs(arguments) do
            local v2 = Template:Clone()
            v2.Visible = true
            v2.Parent = ScrollingFrame
            v2.TextLabel.Text = val.PlayerCount .. " Players"
            v2.Join.MouseButton1Click:Connect(function() -- line: 71
                -- upvalues:
                --  [1] JoinServer (ref)
                --  [2] val (copy)

                JoinServer:FireServer(val.ID)
            end)
        end
    end)
    local LocalPlayer_2 = Players.LocalPlayer
    task.spawn(function() -- line: 79
        -- upvalues:
        --  [1] mouse (copy)

        local Ignored = workspace:FindFirstChild("Ignored")

        if not Ignored then
            return
        end

        local _ = function() --[[ applySirenFilter ]] -- line: 84
            -- upvalues:
            --  [1] Ignored (copy)
            --  [2] mouse (ref)

            local Siren = Ignored:FindFirstChild("Siren")
            local v3 = Siren

            if v3 then
                v3 = Siren:FindFirstChild("Radius")
            end

            if v3 then
                mouse.TargetFilter = v3
            end
        end

        local Siren_1 = Ignored:FindFirstChild("Siren")
        local v4 = Siren_1

        if v4 then
            v4 = Siren_1:FindFirstChild("Radius")
        end

        if v4 then
            mouse.TargetFilter = v4
        end

        Ignored.DescendantAdded:Connect(function(descendant: Instance) -- line: 92
            -- upvalues:
            --  [1] Ignored (copy)
            --  [2] mouse (ref)

            if descendant.Name == "Siren" or descendant.Name == "Radius" then
                local Siren_2 = Ignored:FindFirstChild("Siren")
                local v5 = Siren_2

                if v5 then
                    v5 = Siren_2:FindFirstChild("Radius")
                end

                if v5 then
                    mouse.TargetFilter = v5
                end
            end
        end)
    end)
    CurrentCamera.CameraType = Enum.CameraType.Custom
    task.spawn(function() -- line: 99
        -- upvalues:
        --  [1] Character (copy)
        --  [2] CurrentCamera (copy)

        repeat
            task.wait()
        until Character:WaitForChild("Humanoid")

        CurrentCamera.CameraSubject = Character.Humanoid
    end)

    function changefunc() -- line: 108
        local t_1 = { functions = {}, connect = nil }
        local v6 = nil

        function t_1.connect(_, arg4) -- line: 112
            -- upvalues:
            --  [1] v6 (ref)

            table.insert(v6.functions, arg4)
        end

        v6 = t_1
        local Time = nil

        function v6.updatechanges(_, arg6) -- line: 117
            -- upvalues:
            --  [1] v6 (ref)
            --  [2] Time (ref)

            local v12
            local v8, v9, v10 = pairs(v6.functions)

            while true do
                local v11
                v11, v12 = v8(v9, v10)

                if not v11 then
                    break
                end

                v10 = v11
                spawn(function() -- line: 127
                    -- upvalues:
                    --  [1] v12 (copy)
                    --  [2] arg6 (copy)
                    --  [3] Time (ref)

                    v12(arg6.Press, arg6.Time, Time)
                end)
            end

            Time = arg6.Time
        end

        return v6
    end

    local t_2 = {}
    local t_3 = {}

    function t_2.__index(_, arg8) -- line: 137
        -- upvalues:
        --  [1] t_3 (copy)

        if getmetatable(t_3)[arg8] == nil then
            t_3[arg8] = {}
        end

        return getmetatable(t_3)[arg8]
    end

    function t_2.__newindex(_, arg10, arg11) -- line: 143
        -- upvalues:
        --  [1] t_3 (copy)

        if getmetatable(t_3)[arg10] == nil then
            getmetatable(t_3)[arg10] = { val = arg11, changed = changefunc() }

            return
        end

        getmetatable(t_3)[arg10].val = arg11
        getmetatable(t_3)[arg10].changed:updatechanges(arg11)
    end

    setmetatable(t_3, t_2)
    UserInputService.InputBegan:connect(function(input: InputObject, gameProcessedEvent: boolean) -- line: 155
        -- upvalues:
        --  [1] t_3 (copy)

        if not gameProcessedEvent then
            if
                input.UserInputType ~= Enum.UserInputType.Keyboard
                and input.UserInputType ~= Enum.UserInputType.Gamepad1
            then
                if input.UserInputType == Enum.UserInputType.MouseButton2 then
                    t_3[Enum.UserInputType.MouseButton2.Name] = { Press = true, Time = tick() }
                end

                return
            end
        else
            return
        end

        t_3[input.KeyCode.Name] = { Press = true, Time = tick() }
    end)
    UserInputService.InputEnded:connect(function(
        input_1: InputObject,
        gameProcessedEvent_1: boolean
    ) -- line: 174
        -- upvalues:
        --  [1] t_3 (copy)

        if not gameProcessedEvent_1 then
            if
                input_1.UserInputType ~= Enum.UserInputType.Keyboard
                and input_1.UserInputType ~= Enum.UserInputType.Gamepad1
            then
                if input_1.UserInputType == Enum.UserInputType.MouseButton2 then
                    t_3[Enum.UserInputType.MouseButton2.Name] = { Press = false, Time = tick() }
                end

                return
            end
        else
            return
        end

        t_3[input_1.KeyCode.Name] = { Press = false, Time = tick() }
    end)
    do
        local v17 = false
        t_3.Q.changed:connect(function(value) -- line: 195
            -- upvalues:
            --  [1] v17 (ref)
            --  [2] MainModule_m (copy)
            --  [3] BodyEffects (copy)
            --  [4] LocalPlayer (copy)
            --  [5] Character (copy)
            --  [6] MainGameEvent (copy)

            if
                value
                and v17 == false
                and MainModule_m.Activate(BodyEffects)
                and LocalPlayer.DataFolder.Information:FindFirstChild("JJARC")
                and BodyEffects.Mask.Value == "[Breathing Mask]"
                and Character:FindFirstChild("In-gameMask")
            then
                v17 = true
                MainGameEvent:FireServer("BreathingHAMON")
                wait(2)
                v17 = false
            end
        end)
    end
    do
        local animationTrack_6 = Character.Humanoid.Animator:LoadAnimation(
            ReplicatedStorage.ClientAnimations.Block
        )
        local v18 = false
        t_3.F.changed:connect(function(arg17, _, _) -- line: 205
            -- upvalues:
            --  [1] MainGameEvent (copy)

            MainGameEvent:FireServer("Block", arg17)
        end)
        t_3.ButtonY.changed:connect(function(value_1) -- line: 208
            -- upvalues:
            --  [1] MainGameEvent (copy)

            MainGameEvent:FireServer("Block", value_1)
        end)
        ContextActionService:BindAction("Block", function(arg21, arg22) -- line: 211
            -- upvalues:
            --  [1] v18 (ref)
            --  [2] MainGameEvent (copy)

            if arg22 then
                if arg22 == Enum.UserInputState.Begin then
                    v18 = not v18
                    arg21 = v18
                else
                    arg21 = v18
                end
            end

            MainGameEvent:FireServer("Block", arg21)
        end, true, "Block")
        ContextActionService:SetImage("Block", "rbxassetid://5500315691")
        ContextActionService:SetPosition("Block", UDim2.new(0.65, 0, 0, -140))

        function Blocking(arg23) -- line: 224
            -- upvalues:
            --  [1] animationTrack_6 (copy)

            if arg23 then
                animationTrack_6:Play()

                return
            end

            animationTrack_6:Stop()
        end
    end
    do
        local v19 = false
        t_3.LeftShift.changed:connect(function(arg24, _, _) -- line: 233
            -- upvalues:
            --  [1] v19 (ref)

            if arg24 then
                v19 = true

                return
            end

            v19 = false
        end)
        RunService.Heartbeat:Connect(function() -- line: 240
            -- upvalues:
            --  [1] v19 (ref)

            if _G.AutoSprint then
                v19 = true
            end
        end)
        UserInputService.InputBegan:Connect(function(
            input_2: InputObject,
            gameProcessedEvent_2: boolean
        ) -- line: 245
            -- upvalues:
            --  [1] v19 (ref)

            if gameProcessedEvent_2 then
                return
            end

            if
                input_2.UserInputType == Enum.UserInputType.Gamepad1
                and input_2.KeyCode == Enum.KeyCode.ButtonL3
            then
                v19 = not v19
            end
        end)
        local v20 = false
        ContextActionService:BindAction("Sprint", function(_, arg30) -- line: 255
            -- upvalues:
            --  [1] v20 (ref)
            --  [2] v19 (ref)

            if arg30 and arg30 == Enum.UserInputState.Begin then
                v20 = not v20
                v19 = v20
            end
        end, true, "Sprint")
        ContextActionService:SetImage("Sprint", "rbxassetid://5500316788")
        ContextActionService:SetPosition("Sprint", UDim2.new(0.65, 0, 0, 0))
        local v21 = true
        local v22 = false
        t_3.MouseButton2.changed:connect(function(arg31, _, _) -- line: 265
            -- upvalues:
            --  [1] v21 (ref)
            --  [2] v22 (ref)

            if v21 == false then
                return
            end

            v22 = arg31

            if v22 == false then
                v21 = false
                wait(0.1)
                v21 = true
            end
        end)
        t_3.ButtonL2.changed:connect(function(value_2) -- line: 276
            -- upvalues:
            --  [1] v21 (ref)
            --  [2] v22 (ref)

            if v21 == false then
                return
            end

            v22 = value_2

            if v22 == false then
                v21 = false
                wait(0.1)
                v21 = true
            end
        end)
        local v23 = false

        local function tryStomp() -- line: 288
            -- upvalues:
            --  [1] v23 (ref)
            --  [2] MainModule_m (copy)
            --  [3] BodyEffects (copy)
            --  [4] Character (copy)
            --  [5] animationTrack_4 (copy)
            --  [6] MainGameEvent (copy)

            if v23 == false then
                v23 = true
                task.delay(1.2, function() -- line: 291
                    -- upvalues:
                    --  [1] v23 (ref)

                    v23 = false
                end)

                if not MainModule_m.Activate(BodyEffects) then
                    v23 = false

                    return
                end

                local v27 = workspace:FindPartOnRayWithIgnoreList(
                    Ray.new(
                        Character.LowerTorso.Position,
                        (Vector3.new(0, -Character.UpperTorso.Size.y * 4.5, 0))
                    ),
                    { Character, unpack(MainModule_m.Ignored) }
                )
                local v28 = nil

                if v27 and v27:IsDescendantOf(workspace.Players) then
                    v28 = v27.Parent:FindFirstChild("Humanoid") or v27.Parent.Parent:FindFirstChild(
                        "Humanoid"
                    ) or v27.Parent.Parent.Parent:FindFirstChild("Humanoid")
                end

                if v28 then
                    animationTrack_4:Play(0.1, 1, 1.5)
                    wait(0.75)
                    MainGameEvent:FireServer("Stomp")
                    task.delay(1, reloadHeldGun)
                    wait(0.4)
                end
            end
        end

        ContextActionService:BindAction("Stomp", tryStomp, true, "Stomp")
        ContextActionService:SetImage("Stomp", "rbxassetid://5500317148")
        ContextActionService:SetPosition("Stomp", UDim2.new(0.65, 0, 0, -35))
        t_3.E.changed:connect(function(arg35, _, _) -- line: 313
            -- upvalues:
            --  [1] tryStomp (copy)

            if arg35 then
                tryStomp()
            end
        end)
        t_3.DPadDown.changed:connect(function(value_3) -- line: 318
            -- upvalues:
            --  [1] tryStomp (copy)

            if value_3 then
                tryStomp()
            end
        end)
        local v30 = false
        local v31 = false
        ContextActionService:BindAction("Crouch", function(arg39, arg40) -- line: 325
            -- upvalues:
            --  [1] v30 (ref)
            --  [2] v31 (ref)
            --  [3] BodyEffects (copy)

            if arg40 then
                if arg40 == Enum.UserInputState.Begin then
                    v30 = not v30
                    arg39 = v30
                else
                    arg39 = v30
                end
            end

            v31 = arg39
            BodyEffects.Crouching.Value = v31
        end, true, "Crouch")
        ContextActionService:SetImage("Crouch", "rbxassetid://5500316222")
        ContextActionService:SetPosition("Crouch", UDim2.new(0.65, 0, 0, 35))
        t_3.LeftControl.changed:connect(function(arg41, _, _) -- line: 339
            -- upvalues:
            --  [1] LocalPlayer (copy)
            --  [2] v31 (ref)
            --  [3] BodyEffects (copy)

            if (LocalPlayer:GetAttribute("_crouchKeybind") or Enum.KeyCode.LeftControl) == Enum.KeyCode.LeftControl then
                v31 = arg41
                BodyEffects.Crouching.Value = v31
            end
        end)
        UserInputService.InputEnded:Connect(function(
            input_3: InputObject,
            gameProcessedEvent_3: boolean
        ) -- line: 346
            -- upvalues:
            --  [1] LocalPlayer (copy)
            --  [2] v31 (ref)
            --  [3] BodyEffects (copy)

            if gameProcessedEvent_3 then
                return
            end

            local v33 = LocalPlayer:GetAttribute("_crouchKeybind") or Enum.KeyCode.LeftControl

            if input_3.KeyCode == v33 then
                v31 = false
                BodyEffects.Crouching.Value = false
            end
        end)
        t_3.ButtonB.changed:connect(function(value_4) -- line: 354
            -- upvalues:
            --  [1] v31 (ref)
            --  [2] BodyEffects (copy)

            v31 = value_4
            BodyEffects.Crouching.Value = v31
        end)
        local v34 = false
        UserInputService.InputBegan:Connect(function(
            input_4: InputObject,
            gameProcessedEvent_4: boolean
        ) -- line: 359
            -- upvalues:
            --  [1] v34 (ref)
            --  [2] LocalPlayer (copy)
            --  [3] v31 (ref)
            --  [4] BodyEffects (copy)
            --  [5] Character (copy)
            --  [6] MainGameEvent (copy)

            if gameProcessedEvent_4 or v34 then
                return
            end

            local v35 = LocalPlayer:GetAttribute("_reloadKeybind") or Enum.KeyCode.R
            local v36 = LocalPlayer:GetAttribute("_spitKeybind") or Enum.KeyCode.E
            local v37 = LocalPlayer:GetAttribute("_greetKeybind") or Enum.KeyCode.H
            local v38 = LocalPlayer:GetAttribute("_animationChangeKeybind") or Enum.KeyCode.Z
            local v39 = LocalPlayer:GetAttribute("_crouchKeybind") or Enum.KeyCode.LeftControl

            if input_4.KeyCode == v39 then
                v31 = true
                BodyEffects.Crouching.Value = true
            end

            v39 = {}
            local v40 = LocalPlayer:GetAttribute("_emoteWaveKeybind") or Enum.KeyCode.One
            v39[v40] = "wave"
            v40 = LocalPlayer:GetAttribute("_emoteDanceKeybind") or Enum.KeyCode.Two
            v39[v40] = "dance"
            v40 = LocalPlayer:GetAttribute("_emoteDance2Keybind") or Enum.KeyCode.Three
            v39[v40] = "dance2"
            v40 = LocalPlayer:GetAttribute("_emoteDance3Keybind") or Enum.KeyCode.Four
            v39[v40] = "dance3"
            v40 = LocalPlayer:GetAttribute("_emoteLaughKeybind") or Enum.KeyCode.Five
            v39[v40] = "laugh"
            v40 = LocalPlayer:GetAttribute("_emoteCheerKeybind") or Enum.KeyCode.Six
            v39[v40] = "cheer"
            v40 = LocalPlayer:GetAttribute("_emotePointKeybind") or Enum.KeyCode.Seven
            v39[v40] = "point"
            local v41 = v39[input_4.KeyCode]

            if v41 then
                local Humanoid = Character:FindFirstChildOfClass("Humanoid")

                if Humanoid then
                    pcall(function() -- line: 387
                        -- upvalues:
                        --  [1] Humanoid (copy)
                        --  [2] v41 (copy)

                        Humanoid:PlayEmote(v41)
                    end)
                end
            end

            if input_4.KeyCode == v35 then
                reloadHeldGun()
            end

            if input_4.KeyCode == v37 then
                MainGameEvent:FireServer("Greet")
            end

            if input_4.KeyCode == v38 then
                v37 = LocalPlayer:FindFirstChild("DataFolder")

                if v37 then
                    v37 = LocalPlayer.DataFolder:FindFirstChild("Information")
                end

                v35 = v37

                if v35 then
                    v35 = v37:FindFirstChild("ZombieAnimation")
                end

                v37 = not (v35 and v35.Value == true)

                if v35 then
                    v35.Value = v37
                end

                MainGameEvent:FireServer("ChangeSettings", "ZombieAnimation", v37)
            end

            if input_4.KeyCode == v36 and v31 then
                v34 = true
                MainGameEvent:FireServer("Spit")
                task.delay(1, function() -- line: 405
                    -- upvalues:
                    --  [1] v34 (ref)

                    v34 = false
                end)
            end
        end)
        local v43 = false

        local function tryCarry() -- line: 412
            -- upvalues:
            --  [1] v43 (ref)
            --  [2] BodyEffects (copy)
            --  [3] Character (copy)
            --  [4] MainGameEvent (copy)
            --  [5] v31 (ref)

            if
                v43 == false
                and BodyEffects.Attacking.Value == false
                and BodyEffects["K.O"].Value == false
                and Character:FindFirstChild("GRABBING_CONSTRAINT") == nil
            then
                v43 = true
                MainGameEvent:FireServer("Grabbing", v31)
                wait(0.5)
                v43 = false
            end
        end

        ContextActionService:BindAction("Carry", tryCarry, true, "Carry")
        ContextActionService:SetImage("Carry", "rbxassetid://5500315978")
        ContextActionService:SetPosition("Carry", UDim2.new(0.65, 0, 0, -70))
        t_3.G.changed:connect(function(arg49, _, _) -- line: 423
            -- upvalues:
            --  [1] tryCarry (copy)

            if arg49 then
                tryCarry()
            end
        end)
        t_3.DPadUp.changed:connect(function(value_5) -- line: 428
            -- upvalues:
            --  [1] tryCarry (copy)

            if value_5 then
                tryCarry()
            end
        end)

        local _ = function() --[[ reloadHeldGun ]] -- line: 433
            -- upvalues:
            --  [1] LocalPlayer (copy)
            --  [2] Character (copy)
            --  [3] MainModule_m (copy)
            --  [4] MainGameEvent (copy)

            local v44 = LocalPlayer.Character or Character
            local v45 = MainModule_m.GunHold(v44)

            if v45 then
                MainGameEvent:FireServer("Reload", v45[1])
            end
        end

        ContextActionService:BindAction("Reload", function() -- line: 441
            -- upvalues:
            --  [1] LocalPlayer (copy)
            --  [2] Character (copy)
            --  [3] MainModule_m (copy)
            --  [4] MainGameEvent (copy)

            local v47 = LocalPlayer.Character or Character
            local v48 = MainModule_m.GunHold(v47)

            if v48 then
                MainGameEvent:FireServer("Reload", v48[1])
            end
        end, true, "Reload")
        ContextActionService:SetImage("Reload", "rbxassetid://5500316505")
        ContextActionService:SetPosition("Reload", UDim2.new(0.65, 0, 0, -105))
        t_3.R.changed:connect(function(arg53, _, _) -- line: 446
            -- upvalues:
            --  [1] LocalPlayer (copy)
            --  [2] Character (copy)
            --  [3] MainModule_m (copy)
            --  [4] MainGameEvent (copy)

            if not arg53 then
                return
            end

            local v49 = LocalPlayer:GetAttribute("_reloadKeybind") or Enum.KeyCode.R

            if v49 == Enum.KeyCode.R then
                v49 = LocalPlayer.Character or Character
                local v50 = MainModule_m.GunHold(v49)

                if v50 then
                    MainGameEvent:FireServer("Reload", v50[1])
                end
            end
        end)
        t_3.ButtonX.changed:connect(function(value_6) -- line: 454
            -- upvalues:
            --  [1] LocalPlayer (copy)
            --  [2] Character (copy)
            --  [3] MainModule_m (copy)
            --  [4] MainGameEvent (copy)

            if not value_6 then
                return
            end

            local v51 = LocalPlayer.Character or Character
            local v52 = MainModule_m.GunHold(v51)

            if v52 then
                MainGameEvent:FireServer("Reload", v52[1])
            end
        end)

        if MainModule_m.IsMobile() then
            MainScreenGui.Crew.BottomLeft.Frame.MouseLock.Visible = true
            _G.UpdateAimed(false)
        end

        local v53 = false

        local function clearChallengeRows() -- line: 466
            -- upvalues:
            --  [1] MainScreenGui (copy)

            for _, child_1 in MainScreenGui.ChallengeTask.Body.TaskFrame:GetChildren() do
                if child_1:IsA("Frame") and child_1.Name ~= "Template" then
                    child_1:Destroy()
                end
            end
        end

        local _ = function(arg57) --[[ formatChallengeReset ]] -- line: 474
            return math.round(arg57 / 86400 % 31) .. ":" .. math.round(arg57 / 3600 % 24) .. ":" .. math.round(
                arg57 / 60 % 60
            )
        end

        local function loadChallengeTasks() -- line: 481
            -- upvalues:
            --  [1] v53 (ref)
            --  [2] clearChallengeRows (copy)
            --  [3] ReplicatedStorage (copy)
            --  [4] MainScreenGui (copy)
            --  [5] HttpService (copy)
            --  [6] LocalPlayer (copy)
            --  [7] MainGameEvent (copy)

            if v53 then
                return
            end

            v53 = true
            clearChallengeRows()
            local v56, v57 = ReplicatedStorage.RemoteFunction.RemoteFunction:InvokeServer(
                "LoadTask"
            )
            v57 *= 604800
            MainScreenGui.ChallengeTask.Body.Reset.Text = math.round(v57 / 86400 % 31) .. ":" .. math.round(
                v57 / 3600 % 24
            ) .. ":" .. math.round(v57 / 60 % 60)
            local decodedValue = HttpService:JSONDecode(LocalPlayer.DataFolder.TaskInfo.Value)
            local decodedValue_1 = HttpService:JSONDecode(LocalPlayer.DataFolder.TaskClaimed.Value)

            for key_3, val_1 in pairs(v56) do
                local v61 = decodedValue[val_1[2][1]] or 0
                local v62 = val_1[2][2]
                local v63 = MainScreenGui.ChallengeTask.Body.TaskFrame.Template:Clone()
                v63.Visible = true
                v63.Name = val_1[2][1]
                v63.ImageLabel.Image = val_1[3]
                v63.Frame.TaskText.Text = val_1[4]
                v63.Frame.AmountText.Text = v61 .. "/" .. v62
                v63.Frame.Frame.GreenBar.Size = UDim2.new(math.clamp(v61 / v62, 0, 1), 0, 1, 0)
                v63.Frame.RewardText.Text = val_1[1][2]

                if decodedValue_1[tostring(key_3)] then
                    v63.Frame.ClaimButton.Text = "CLAIMED"
                else
                    v63.Frame.UIStroke.Enabled = false
                end

                v63.Parent = MainScreenGui.ChallengeTask.Body.TaskFrame
                v63.Frame.ClaimButton.MouseButton1Click:Connect(function() -- line: 509
                    -- upvalues:
                    --  [1] MainGameEvent (ref)
                    --  [2] key_3 (copy)
                    --  [3] v61 (copy)
                    --  [4] v62 (copy)
                    --  [5] v63 (copy)

                    MainGameEvent:FireServer("ClaimTask", key_3)

                    if v61 >= v62 then
                        v63.Frame.UIStroke.Enabled = true
                        v63.Frame.ClaimButton.Text = "CLAIMED"
                    end
                end)
            end

            task.wait(1)
            v53 = false
        end

        MainScreenGui.Crew.BottomLeft.Frame.Task.MouseButton1Click:Connect(function() -- line: 521
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] loadChallengeTasks (copy)

            MainScreenGui.ChallengeTask.Visible = not MainScreenGui.ChallengeTask.Visible

            if MainScreenGui.ChallengeTask.Visible then
                loadChallengeTasks()
            end
        end)
        MainScreenGui.ChallengeTask.Body.CloseButton.MouseButton1Click:connect(function() -- line: 528
            -- upvalues:
            --  [1] MainScreenGui (copy)

            MainScreenGui.ChallengeTask.Visible = false
        end)
        Character:WaitForChild("Humanoid").Jumping:Connect(function(active: boolean) -- line: 532
            -- upvalues:
            --  [1] MainGameEvent (copy)

            if active then
                MainGameEvent:FireServer("TaskJump")
            end
        end)

        if UserInputService.GamepadEnabled then
            workspace.DescendantAdded:connect(function(descendant_4: Instance) -- line: 539
                if descendant_4.Name == "Blood_Decal" then
                    descendant_4.Transparency = 1

                    return
                end

                if descendant_4.Name == "BloodParticle" then
                    descendant_4.Transparency = NumberSequence.new(1)
                end
            end)
        end

        local t_10 = { timer = tick(), times = 0, disabling = false }
        LocalPlayer.Backpack.ChildAdded:connect(function(child_17: Instance) -- line: 554
            -- upvalues:
            --  [1] t_10 (copy)
            --  [2] StarterGui (copy)

            if child_17:IsA("Tool") then
                if tick() - t_10.timer < 0.2 then
                    t_10.times += 1
                else
                    t_10.times = 0
                end

                if t_10.times >= 4 and t_10.disabling == false then
                    t_10.disabling = true
                    StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)
                    delay(1, function() -- line: 564
                        -- upvalues:
                        --  [1] t_10 (ref)
                        --  [2] StarterGui (ref)

                        t_10.disabling = false
                        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, true)
                    end)
                end

                t_10.timer = tick()
            end
        end)
        BodyEffects.ChildAdded:connect(function(child_18: Instance) -- line: 572
            if child_18.Name == "Block" then
                Blocking(true)
            end
        end)
        BodyEffects.ChildRemoved:connect(function(child_19: Instance) -- line: 577
            if child_19.Name == "Block" then
                Blocking(false)
            end
        end)
        MainScreenGui.AmmoFrame.Visible = false
        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, true)
        BodyEffects["K.O"].Changed:Connect(function(arg63) -- line: 585
            -- upvalues:
            --  [1] CurrentCamera (copy)
            --  [2] Character (copy)
            --  [3] StarterGui (copy)

            if arg63 then
                CurrentCamera.CameraSubject = Character.UpperTorso
                StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)

                return
            end

            CurrentCamera.CameraSubject = Character.Humanoid
            StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, true)
        end)
        local Value = LocalPlayer.DataFolder.Currency.Value

        local function makeMoneyChangeGUI(arg64) -- line: 596
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] MainScreenGui (copy)
            --  [3] TweenService (copy)

            script.CurrencySound:Play()
            local color_2

            if arg64 > 0 then
                color_2 = Color3.fromRGB(95, 255, 87)
                arg64 = "+ $" .. MainModule_m.AddComma(arg64)
            else
                color_2 = Color3.fromRGB(194, 0, 0)
                arg64 = "- $" .. MainModule_m.AddComma((math.abs(arg64)))
            end

            local MONEYDELTA_TextLabel = Instance.new("TextLabel")
            MONEYDELTA_TextLabel.Name = "MONEYDELTA"
            MONEYDELTA_TextLabel.Text = arg64
            MONEYDELTA_TextLabel.BackgroundTransparency = 1
            MONEYDELTA_TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
            MONEYDELTA_TextLabel.Position = UDim2.new(0.5, 0, 0, 40)
            MONEYDELTA_TextLabel.TextColor3 = color_2
            MONEYDELTA_TextLabel.Size = UDim2.new(0, 50, 0, 50)
            MONEYDELTA_TextLabel.Font = Enum.Font.GothamBold
            MONEYDELTA_TextLabel.TextSize = 25
            MONEYDELTA_TextLabel.Parent = MainScreenGui
            delay(0.3, function() -- line: 617
                -- upvalues:
                --  [1] TweenService (ref)
                --  [2] MONEYDELTA_TextLabel (copy)

                TweenService:Create(
                    MONEYDELTA_TextLabel,
                    TweenInfo.new(1),
                    { Position = UDim2.new(0.5, 0, 0, -40), TextTransparency = 1 }
                ):Play()
                wait(1)
                MONEYDELTA_TextLabel:Destroy()
            end)
        end

        LocalPlayer:WaitForChild("DataFolder").Currency.Changed:connect(function() -- line: 627
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] MainModule_m (copy)
            --  [3] LocalPlayer (copy)
            --  [4] Value (ref)
            --  [5] makeMoneyChangeGUI (copy)

            MainScreenGui.MoneyText.Text = "$" .. MainModule_m.AddComma(
                LocalPlayer:WaitForChild("DataFolder").Currency.Value
            )

            if Value ~= nil then
                makeMoneyChangeGUI(LocalPlayer:WaitForChild("DataFolder").Currency.Value - Value)
            end

            Value = LocalPlayer:WaitForChild("DataFolder").Currency.Value
        end)
        MainScreenGui.MoneyText.Text = "$" .. MainModule_m.AddComma(
            LocalPlayer:WaitForChild("DataFolder").Currency.Value
        )
        BodyEffects:WaitForChild("GunShotChanges")
        BodyEffects.GunShotChanges.Changed:connect(function() -- line: 636
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] Character (copy)
            --  [3] animationTrack_2 (copy)
            --  [4] animationTrack_3 (copy)

            local v69 = MainModule_m.GunHold(Character)

            if v69 == nil or v69 == false then
                return
            end

            local v70 = not v69 or not v69[1] or not (v69[1].Ammo.Value <= 0)

            if v69[1].Name == "[Flamethrower]" then
                return
            end

            if
                _G.Aimed
                or v69[1].Name == "[Shotgun]"
                or v69[1].Name == "[Rifle]"
                or v69[1].Name == "[TacticalShotgun]"
                or v69[1].Name == "[AR]"
                or v69[1].Name == "[AUG]"
                or v69[1].Name == "[AK47]"
                or v69[1].Name == "[Scar]"
                or v69[1].Name == "[LMG]"
                or v69[1].Name == "[SilencerAR]"
            then
                if v70 then
                    if v69[1].Name ~= "[Minigun]" then
                        animationTrack_2:Play()
                    end

                    return
                end
            elseif v70 and v69[1].Name ~= "[Minigun]" then
                animationTrack_3:Play(0.1, 1, 1.25)
            end
        end)

        function ReplicatedStorage.RemoteFunction.RemoteFunction.OnClientInvoke(arg65, ...) -- line: 663
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] Character (copy)
            --  [3] mouse (copy)
            --  [4] animationTrack_2 (copy)
            --  [5] animationTrack_3 (copy)
            --  [6] MainScreenGui (copy)
            --  [7] RunService (copy)

            if arg65 == "Aim" then
                local v71, v72 = ...
                local v73 = MainModule_m.GunHold(Character)

                if v73 == nil or v73 == false then
                    return
                end

                local v74 = not v73 or not v73[1] or not (v73[1].Ammo.Value <= 0)
                local Unit

                if _G.Aimed or v73[1].Name == "[Shotgun]" or v73[1].Name == "[Rifle]" or v73[1].Name == "[AR]" then
                    Unit = (mouse.Hit.p - v71).unit

                    if v74 then
                        animationTrack_2:Play()
                    end
                else
                    local P = mouse.Hit.p
                    local v76 = math.random() > 0.5 and math.random() or math.random() * -1
                    Unit = (P + Vector3.new(0, v76, 0) - v71).unit

                    if v74 then
                        animationTrack_3:Play(0.1, 1, 1.25)
                    end
                end

                if _G.GUN_COMBAT_TOGGLE then
                    if v72 ~= true then
                        for _, val_2 in pairs(workspace.Players:GetChildren()) do
                            if
                                val_2 ~= Character
                                and val_2:FindFirstChild("Humanoid")
                                and val_2.Humanoid.Health > 0
                                and val_2:FindFirstChild("UpperTorso")
                                and (val_2.UpperTorso.Position - Character.UpperTorso.Position).magnitude < 5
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
                if arg65 == "FluxedChannel" then
                    return mouse.Hit.p
                end

                if arg65 == "CLOSECOMBAT" then
                    local Players_1 = workspace.Players

                    for _, val_3 in pairs(Players_1:GetChildren()) do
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

                    return false
                end

                if arg65 ~= "LOCK_PICK" then
                    if arg65 == "Join/Leave" then
                        local AreYouSure = MainScreenGui.AreYouSure
                        AreYouSure.Visible = true
                        local v81 = nil
                        local v82 = AreYouSure.TextButton2.Activated:connect(function() -- line: 724
                            -- upvalues:
                            --  [1] v81 (ref)

                            v81 = false
                        end)

                        repeat
                            task.wait()
                        until v81 ~= nil

                        AreYouSure.TextButton.Activated:connect(function() -- line: 733
                            -- upvalues:
                            --  [1] v81 (ref)

                            v81 = true
                        end):disconnect()
                        v82:disconnect()
                        AreYouSure.Visible = false

                        return nil
                    end

                    return
                else
                    local LockPick = MainScreenGui.LockPick
                    LockPick.Visible = true
                    local v84 = false
                    local v85 = nil
                    v85 = mouse.Button1Down:connect(function() -- line: 747
                        -- upvalues:
                        --  [1] v84 (ref)
                        --  [2] v85 (ref)

                        v84 = true
                        v85:disconnect()
                    end)
                    local v86 = 0

                    while v84 == false do
                        v86 += 0.01
                        local v87 = v86 % 1
                        v86 = if not (v87 > 0.3) then v86 else if not (v87 < 0.7) then v86 else v86 + 0.01
                        LockPick.Green.Position = UDim2.new(v86 % 1, 0, 0.5, 0)
                        RunService.Heartbeat:wait()
                    end

                    local v88 = v86 % 1
                    LockPick.Visible = false

                    if v88 > 0.4 and v88 < 0.6 then
                        return true
                    end

                    return false
                end
            end
        end

        CurrentCamera:ClearAllChildren()
        local animationTrack_7 = Character.Humanoid.Animator:LoadAnimation(
            ReplicatedStorage.ClientAnimations.Bicycling
        )
        local animationTrack_8 = Character.Humanoid.Animator:LoadAnimation(
            ReplicatedStorage.ClientAnimations.CartRide
        )
        MainGameEvent:FireServer("IS_MOBILE", MainModule_m.IsMobile())

        if _G.updateFerrisWheel == nil then
            _G.updateFerrisWheel = false
            _G.updateBullAnimation = false
        end

        for _, child_2 in pairs(workspace.Ignored.Shop:GetChildren()) do
            if child_2:FindFirstChild("Highlight") then
                child_2.Highlight:Destroy()
            end

            if child_2:FindFirstChild("ClickDetector") then
                local ClickDetector = child_2.ClickDetector
                ClickDetector.MouseHoverEnter:Connect(function() -- line: 782
                    -- upvalues:
                    --  [1] child_2 (copy)

                    local Highlight = Instance.new("Highlight", child_2)
                    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
                    Highlight.FillTransparency = 1
                    Highlight.OutlineTransparency = 1
                    Highlight.OutlineColor = Color3.fromRGB(0)
                end)
                ClickDetector.MouseHoverLeave:Connect(function() -- line: 789
                    -- upvalues:
                    --  [1] child_2 (copy)

                    if child_2:FindFirstChild("Highlight") then
                        child_2.Highlight:Destroy()
                    end
                end)
            end
        end

        local _ = { "19323823", "19323854" }
        local _ = {
            "19003948",
            "19003957",
            "19003971",
            "19003978",
            "19003982",
            "19003990",
            "19003998"
        }
        local t_15 = {}

        function diddy(...) -- line: 800
            local v91 = ...
            game.StarterGui:SetCore(
                "SendNotification",
                { Duration = 3.5, Title = v91[1], Text = v91[2] }
            )
            script.notification:Play()
        end

        MainGameEvent.OnClientEvent:connect(function(arg66, ...) -- line: 810
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] TweenService (copy)
            --  [3] MainGameEvent (copy)
            --  [4] ReplicatedStorage (copy)
            --  [5] RunService (copy)
            --  [6] Character (copy)
            --  [7] CurrentCamera (copy)
            --  [8] GunHandler_m (copy)
            --  [9] Debris (copy)
            --  [10] t_15 (copy)
            --  [11] MainModule_m (copy)
            --  [12] animationTrack_8 (copy)
            --  [13] animationTrack_7 (copy)

            if arg66 == "diddy" then
                diddy(...)
            end

            if arg66 == "KILLED" then
                local Killed = MainScreenGui.Killed
                Killed.TextLabel.Text = "Killed " .. ...
                TweenService:Create(
                    Killed,
                    TweenInfo.new(5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
                    { BackgroundTransparency = 1 }
                ):Play()
                wait(5)
                Killed.Visible = false
            end

            if arg66 == "HitMarker" then
                if game.ReplicatedStorage.ClientSettings.VIEWHIT.Value == false then
                    return
                end

                script.meow:Play()

                for _, _ in MainScreenGui.Aim.HitMarker:GetChildren() do
                    v.BackgroundTransparency = 0
                    game.TweenService:Create(v, TweenInfo.new(0.5), { BackgroundTransparency = 1 }):Play()
                end
            end

            if arg66 == "DROPCASHALL" then
                MainGameEvent:FireServer("DROP_CASH_ALL")
            end

            if arg66 == "MSG" then
                local StormMoving = MainScreenGui.StormMoving
                StormMoving.Visible = true
                local EasingStyle_Linear_1 = Enum.EasingStyle.Linear
                local v95 = TweenService
                local tweenInfo_3 = TweenInfo.new(1, EasingStyle_Linear_1)
                local t_16 = { Position = nil }
                local New_3 = UDim2.new(0.8, 0, 0)
                t_16.Position = New_3
                v95:Create(StormMoving, tweenInfo_3, t_16):Play()
                local v97 = 4

                repeat
                    wait(1)
                    v97 -= 1
                    StormMoving.TextLabel.Text = "Storm is moving in " .. v97 .. " seconds..."
                until v97 == 0

                local EasingStyle_Linear_2 = Enum.EasingStyle.Linear
                local v100 = TweenService
                local tweenInfo_4 = TweenInfo.new(0.5, EasingStyle_Linear_2)
                local t_17 = { Position = nil }
                local New_4 = UDim2.new(0.976, 0, 0)
                t_17.Position = New_4
                v100:Create(StormMoving, tweenInfo_4, t_17):Play()
                wait(0.5)
                StormMoving.Visible = false
                StormMoving.Position = UDim2.new(0.976, 0, 0)
            end

            if arg66 == "ReportSent" then
                _G.Notification("Report Sent!", 0.7)

                return
            end

            if arg66 == "Shout" then
                local TextLabel_3 = Instance.new("TextLabel")
                local New_5 = UDim2.new(1, 0, 1, 0)
                TextLabel_3.Size = New_5
                local New_6 = Color3.new(0.192157, 0.192157, 0.192157)
                TextLabel_3.BackgroundColor3 = New_6
                TextLabel_3.BackgroundTransparency = 0
                TextLabel_3.Text = ...
                local New_7 = Color3.new(0.956863, 0.956863, 0.956863)
                TextLabel_3.TextColor3 = New_7
                TextLabel_3.TextStrokeTransparency = 0
                local New_8 = Color3.new(0.184314, 0.184314, 0.184314)
                TextLabel_3.TextStrokeColor3 = New_8
                TextLabel_3.TextSize = 30
                TextLabel_3.ZIndex = 10
                TextLabel_3.Font = Enum.Font.Oswald
                local Notified = MainScreenGui.Notified
                TextLabel_3.Parent = Notified
                wait(1.6)
                TweenService:Create(
                    TextLabel_3,
                    TweenInfo.new(2, Enum.EasingStyle.Linear),
                    { TextTransparency = 1, TextStrokeTransparency = 1 }
                ):Play()
                wait(2)
                TextLabel_3:Destroy()

                return
            end

            local Position_1
            local v123, v124

            if arg66 == "ShotFrom" then
                v123 = ...
                v124 = ReplicatedStorage.DMGIndicator:Clone()
                local DamageIndicator = MainScreenGui.DamageIndicator
                v124.Parent = DamageIndicator
                v124.Visible = true

                for index = 0, 1, 0.01 do
                    RunService.Heartbeat:wait()
                    Position_1 = Character.LowerTorso.Position
                    local Unit_1 = (v123 - Position_1).unit
                    local New_9 = CFrame.new(Position_1):toObjectSpace(CurrentCamera.CFrame).p.unit
                    v124.Rotation = math.deg((math.atan2(Unit_1.x, -Unit_1.z))) + math.deg(
                        (math.atan2(New_9.x, New_9.z))
                    )
                    v124.ImageTransparency = index
                end

                v124:Destroy()

                return
            end

            if arg66 == "ClientBullet" then
                local v130, v131, v132
                v123, v124, v130, v131, v132, Position_1 = ...

                if v123 == Character then
                    return
                end

                GunHandler_m.Shoot(
                    {
                        Shooter = v123,
                        AimPosition = v131,
                        Hit = v132,
                        Normal = Position_1,
                        Handle = v124,
                        ForcedOrigin = v130
                    }
                )

                return
            else
                local v136, v137, v141

                if arg66 == "ShootingRecoil" then
                    v136 = if not (math.random() > 0.5) then -0.008726646259971648 else 0.008726646259971648
                    v137 = CurrentCamera
                    v141 = CurrentCamera.CFrame * CFrame.Angles(0.004363323129985824, v136 * 0.5, 0)
                    v137.CFrame = v141

                    return
                end

                if arg66 == "FerrisWheelUPDATE" then
                    v136, v137, v141 = ...
                    task.spawn(function() -- line: 922
                        -- upvalues:
                        --  [1] v136 (copy)
                        --  [2] v137 (copy)
                        --  [3] TweenService (ref)
                        --  [4] v141 (copy)

                        if _G.updateFerrisWheel == false then
                            _G.updateFerrisWheel = true
                            local Wheel = v136:WaitForChild("Wheel")
                            local Center = Wheel:WaitForChild("Center")

                            for _, val_4 in pairs(Wheel:GetDescendants()) do
                                if val_4:IsA("BasePart") and val_4 ~= Center then
                                    val_4.Anchored = false
                                end
                            end

                            local t_19 = {}

                            for _, val_5 in pairs(Wheel:GetDescendants()) do
                                if val_5:IsA("RopeConstraint") then
                                    table.insert(t_19, { val_5.Attachment0, val_5.Attachment1 })
                                end
                            end

                            _G.updateFerrisWheel = t_19
                        else
                            while true do
                                if _G.updateFerrisWheel ~= true then
                                    break
                                end

                                task.wait()
                            end
                        end

                        v136.Wheel.Center.CFrame = v137 * CFrame.Angles(-1.5707963267948966, 0, 0)
                        TweenService:Create(
                            v136.Wheel.Center,
                            TweenInfo.new(v141, Enum.EasingStyle.Linear),
                            { CFrame = v137 }
                        ):Play()
                        local v146 = v136.Wheel.Center:GetPropertyChangedSignal("CFrame"):connect(
                            function() -- line: 948
                                for _, val_6 in pairs(_G.updateFerrisWheel) do
                                    local _ = val_6[1].WorldPosition
                                    local Parent = val_6[2].Parent.Parent.Parent
                                    local New_10 = CFrame.new
                                    local P_1 = (val_6[1].Parent.CFrame * CFrame.new(
                                        val_6[1].Position
                                    )).p
                                    local v149 = New_10(
                                        P_1,
                                        (val_6[1].Parent.CFrame * CFrame.new(val_6[1].Position) - Vector3.new(0, 1, 0)).p
                                    )
                                    Parent:SetPrimaryPartCFrame(
                                        v149 * CFrame.Angles(
                                            1.5707963267948966,
                                            1.5707963267948966,
                                            0
                                        )
                                    )
                                end
                            end
                        )
                        task.wait(v141)
                        v146:Disconnect()
                    end)

                    return
                end

                if arg66 == "BullAnimationSteering" then
                    v136, v137, v141 = ...
                    local BullControls = MainScreenGui.BullControls
                    BullControls.Visible = true

                    if v136 == 1 then
                        BullControls.Up.ImageColor3 = Color3.new(1, 0, 0)
                        BullControls.Down.ImageColor3 = Color3.new(0, 0, 0)
                    elseif v136 == -1 then
                        BullControls.Up.ImageColor3 = Color3.new(0, 0, 0)
                        BullControls.Down.ImageColor3 = Color3.new(1, 0, 0)
                    else
                        BullControls.Up.ImageColor3 = Color3.new(0, 0, 0)
                        BullControls.Down.ImageColor3 = Color3.new(0, 0, 0)
                    end

                    if v137 == 1 then
                        BullControls.Right.ImageColor3 = Color3.new(1, 0, 0)
                        BullControls.Left.ImageColor3 = Color3.new(0, 0, 0)
                    elseif v137 == -1 then
                        BullControls.Right.ImageColor3 = Color3.new(0, 0, 0)
                        BullControls.Left.ImageColor3 = Color3.new(1, 0, 0)
                    else
                        BullControls.Right.ImageColor3 = Color3.new(0, 0, 0)
                        BullControls.Left.ImageColor3 = Color3.new(0, 0, 0)
                    end

                    if v141.Throttle == 1 then
                        local Up_3 = BullControls.Up
                        local New_11 = TweenInfo.new
                        local v176 = TweenService
                        New_11 = New_11(0.1, Enum.EasingStyle.Linear)
                        v176:Create(Up_3, New_11, { Position = UDim2.new(0.5, 0, 0, -10) }):Play()
                    elseif v141.Throttle == -1 then
                        local Down_3 = BullControls.Down
                        local New_12 = TweenInfo.new
                        local v177 = TweenService
                        New_12 = New_12(0.1, Enum.EasingStyle.Linear)
                        v177:Create(Down_3, New_12, { Position = UDim2.new(0.5, 0, 1, 10) }):Play()
                    else
                        local Up_4 = BullControls.Up
                        local New_13 = TweenInfo.new
                        local v178 = TweenService
                        New_13 = New_13(0.1, Enum.EasingStyle.Linear)
                        v178:Create(Up_4, New_13, { Position = UDim2.new(0.5, 0, 0, 0) }):Play()
                        local Down_4 = BullControls.Down
                        local New_14 = TweenInfo.new
                        local v179 = TweenService
                        New_14 = New_14(0.1, Enum.EasingStyle.Linear)
                        v179:Create(Down_4, New_14, { Position = UDim2.new(0.5, 0, 1, 0) }):Play()
                    end

                    if v141.Steer == 1 then
                        local Right_3 = BullControls.Right
                        local New_15 = TweenInfo.new
                        local v180 = TweenService
                        New_15 = New_15(0.1, Enum.EasingStyle.Linear)
                        v180:Create(Right_3, New_15, { Position = UDim2.new(1, 10, 0.5, 0) }):Play()
                    elseif v141.Steer == -1 then
                        local Left_3 = BullControls.Left
                        local New_16 = TweenInfo.new
                        local v181 = TweenService
                        New_16 = New_16(0.1, Enum.EasingStyle.Linear)
                        v181:Create(Left_3, New_16, { Position = UDim2.new(0, -10, 0.5, 0) }):Play()
                    else
                        local Right_4 = BullControls.Right
                        local New_17 = TweenInfo.new
                        local v182 = TweenService
                        New_17 = New_17(0.1, Enum.EasingStyle.Linear)
                        v182:Create(Right_4, New_17, { Position = UDim2.new(1, 0, 0.5, 0) }):Play()
                        local Left_4 = BullControls.Left
                        local New_18 = TweenInfo.new
                        local v183 = TweenService
                        New_18 = New_18(0.1, Enum.EasingStyle.Linear)
                        v183:Create(Left_4, New_18, { Position = UDim2.new(0, 0, 0.5, 0) }):Play()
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
                elseif arg66 == "GhostVisible" then
                    if _G.Halloween ~= true then
                        return
                    end

                    v136, v137 = ...

                    if v136 == Character.Name then
                        return
                    end

                    local v185 = ReplicatedStorage.OctoberS:Clone()
                    local New_19 = CFrame.new(v137)
                    local Angles = CFrame.Angles(0, math.random() * 3.141592653589793 * 2, 0)
                    v185:SetPrimaryPartCFrame(New_19 * Angles)
                    local t_30 = {}

                    for _, val_7 in pairs(v185:GetDescendants()) do
                        if val_7:IsA("BasePart") then
                            table.insert(t_30, { val_7, val_7.Transparency })
                            val_7.Transparency = 1
                            val_7.CanCollide = false
                            val_7.Anchored = true
                        end
                    end

                    local t_32 = {
                        "rbxassetid://6552916415",
                        "rbxassetid://3061643137",
                        "rbxassetid://1586343289",
                        "rbxassetid://2094629128"
                    }
                    local ContentProvider = game:GetService("ContentProvider")
                    local v189 = #t_32
                    ContentProvider:PreloadAsync(t_32, function() -- line: 1050
                        -- upvalues:
                        --  [1] v189 (ref)

                        v189 -= 1
                    end)

                    repeat
                        wait()
                    until v189 <= 0

                    local v190 = false
                    v185.Ghost.PrimaryPart.Touched:connect(function(otherPart: BasePart) -- line: 1060
                        -- upvalues:
                        --  [1] v190 (ref)
                        --  [2] Character (ref)
                        --  [3] t_30 (copy)
                        --  [4] TweenService (ref)
                        --  [5] Debris (ref)
                        --  [6] v185 (copy)
                        --  [7] ReplicatedStorage (ref)
                        --  [8] t_32 (copy)
                        --  [9] MainScreenGui (ref)

                        if v190 == false and otherPart:IsDescendantOf(Character) then
                            v190 = true

                            for _, val_8 in pairs(t_30) do
                                val_8[1].Transparency = val_8[2]

                                if val_8[1].Name == "CONE" then
                                    TweenService:Create(
                                        val_8[1],
                                        TweenInfo.new(15, Enum.EasingStyle.Linear),
                                        {
                                            Size = val_8[1].Size * Vector3.new(0, 1, 0),
                                            Transparency = 1
                                        }
                                    ):Play()
                                else
                                    TweenService:Create(
                                        val_8[1],
                                        TweenInfo.new(10, Enum.EasingStyle.Linear),
                                        {
                                            CFrame = val_8[1].CFrame + Vector3.new(0, 50, 0),
                                            Transparency = 1
                                        }
                                    ):Play()
                                end
                            end

                            Debris:AddItem(v185, 20)
                            ReplicatedStorage.OctoberS["INITIALJS" .. math.random(1, 3)]:Play()
                            local ImageLabel = Instance.new("ImageLabel")
                            ImageLabel.Image = t_32[math.random(#t_32)]
                            ImageLabel.BackgroundTransparency = 1
                            ImageLabel.Size = UDim2.new(1, 0, 1, 0)
                            ImageLabel.Parent = MainScreenGui
                            task.wait(0.5)
                            TweenService:Create(
                                ImageLabel,
                                TweenInfo.new(1, Enum.EasingStyle.Bounce),
                                { ImageTransparency = 1 }
                            ):Play()
                            Debris:AddItem(ImageLabel, 1)
                            task.wait(0.5)
                        end
                    end)
                    v185.Parent = workspace.Ignored
                    Debris:AddItem(v185, 120)

                    return
                elseif arg66 == "FLAG_LOCATION" then
                    local v197 = ...

                    if _G.FLAGLOCATION == nil then
                        _G.FLAGLOCATION = {}
                    end

                    if _G.FLAGLOCATION[v197] ~= true then
                        local FLAGLOCATION = _G.FLAGLOCATION
                        FLAGLOCATION[v197] = true
                        local Main_2

                        repeat
                            if (Character.HumanoidRootPart.Position - v197.Main.Position).magnitude > 0 then
                                local v207 = ReplicatedStorage.DotGui:Clone()
                                local Dot = v207.Dot
                                local Wedge = v197.Wedge.Color
                                Dot.ImageColor3 = Wedge
                                v207.Enabled = true
                                v207.Active = true
                                v207.Parent = v197.Main
                                local tweenInfo_9 = TweenInfo.new(1, Enum.EasingStyle.Linear)
                                local t_36 = { Size = nil }
                                local New_20 = UDim2.new(0, 1, 0, 1)
                                t_36.Size = New_20
                                TweenService:Create(v207, tweenInfo_9, t_36):Play()
                                Debris:AddItem(v207, 1)
                            end

                            task.wait(1.5)
                            Main_2 = v197.Main.Anchored
                        until Main_2 == true

                        local FLAGLOCATION_1 = _G.FLAGLOCATION
                        FLAGLOCATION_1[v197] = false

                        return
                    end
                elseif arg66 == "UPDATEBRFFA" then
                    local v216 = ...

                    if tonumber(v216) then
                        local v218 = MainScreenGui.BattleRoyaleFFA.Teams:FindFirstChild(v216)

                        if v218 then
                            t_15[v216] = t_15[v216] and 0
                            t_15[v216] = t_15[v216] + 1
                            v218.KillText.Text = t_15[v216] .. " Kills"

                            return
                        end
                    end
                else
                    if arg66 == "BAGGED" then
                        local TextLabel_4 = Instance.new("TextLabel")
                        local New_21 = Vector2.new(0.5, 0)
                        TextLabel_4.AnchorPoint = New_21
                        local New_22 = UDim2.new(0.5, 0, 0.5, 0)
                        TextLabel_4.Position = New_22
                        TextLabel_4.BackgroundTransparency = 1
                        TextLabel_4.Text = ... .. " bagged you"
                        local New_23 = Color3.new(1, 0, 0)
                        TextLabel_4.TextColor3 = New_23
                        TextLabel_4.TextSize = 35
                        TextLabel_4.Font = Enum.Font.SourceSans
                        TextLabel_4.Parent = MainScreenGui
                        wait(1)
                        TweenService:Create(
                            TextLabel_4,
                            TweenInfo.new(1, Enum.EasingStyle.Linear),
                            { TextTransparency = 1 }
                        ):Play()
                        wait(1)
                        TextLabel_4:Destroy()

                        return
                    end

                    if arg66 == "Notified" then
                        local TextLabel_5 = Instance.new("TextLabel")
                        local New_24 = UDim2.new(1, 0, 1, 0)
                        TextLabel_5.Size = New_24
                        local New_25 = Color3.new(0.192157, 0.192157, 0.192157)
                        TextLabel_5.BackgroundColor3 = New_25
                        TextLabel_5.BackgroundTransparency = 0
                        TextLabel_5.Text = ...
                        local New_26 = Color3.new(0.956863, 0.956863, 0.956863)
                        TextLabel_5.TextColor3 = New_26
                        TextLabel_5.TextStrokeTransparency = 0
                        local New_27 = Color3.new(0.184314, 0.184314, 0.184314)
                        TextLabel_5.TextStrokeColor3 = New_27
                        TextLabel_5.TextSize = 30
                        TextLabel_5.ZIndex = 10
                        TextLabel_5.Font = Enum.Font.Oswald
                        local Notified_1 = MainScreenGui.Notified
                        TextLabel_5.Parent = Notified_1
                        wait(1.6)
                        TweenService:Create(
                            TextLabel_5,
                            TweenInfo.new(2, Enum.EasingStyle.Linear),
                            { TextTransparency = 1, TextStrokeTransparency = 1 }
                        ):Play()
                        wait(2)
                        TextLabel_5:Destroy()

                        return
                    end

                    if arg66 == "BountyPostersCooldown" then
                        local v263 = ...
                        local BountyPosters = workspace.MAP.BountyPosters

                        for _, val_9 in BountyPosters:GetChildren() do
                            if val_9:FindFirstChild("Info") and val_9.Info:FindFirstChild(
                                "BillboardGui"
                            ) then
                                task.spawn(function() -- line: 1181
                                    -- upvalues:
                                    --  [1] v263 (copy)
                                    --  [2] val_9 (copy)

                                    for index_1 = v263, 0, -1 do
                                        local Timer = val_9.Info.BillboardGui:FindFirstChild(
                                            "Timer"
                                        )

                                        if Timer then
                                            Timer.Text = string.format(
                                                "%02d:%02d",
                                                math.floor(index_1 / 60),
                                                index_1 % 60
                                            )
                                        end

                                        task.wait(1)
                                    end

                                    local Timer_1 = val_9.Info.BillboardGui:FindFirstChild("Timer")

                                    if Timer_1 then
                                        Timer_1.Text = ""
                                    end
                                end)
                            end
                        end

                        return
                    end

                    if arg66 == "PlaySetBountySound" then
                        UDim2.new(0.976, 0, 0)

                        for _, child_4 in workspace.MAP.BountyPosters:GetChildren() do
                            if child_4:FindFirstChild("Info") and child_4.Info:FindFirstChild(
                                "Sound"
                            ) then
                                child_4.Info.Sound:Play()
                            end
                        end

                        return
                    end

                    local v270

                    if arg66 == "HighBounty" then
                        local v269
                        v269, v270 = ...

                        if not v269 or not v270 or v270 < 1000000 then
                            return
                        end

                        local NewBounty = game.Players.LocalPlayer.PlayerGui.Bounty.NewBounty
                        local Amount = NewBounty.Amount
                        local v273 = MainModule_m.AddComma(v270)
                        Amount.Text = "$" .. v273
                        NewBounty.PlayerName.Text = "@" .. v269.Name
                        NewBounty.PlayerDisplay.Text = v269.DisplayName
                        local g_pcall = pcall
                        local v275
                        g_pcall, v275 = g_pcall(function() -- line: 1213
                            -- upvalues:
                            --  [1] v269 (copy)

                            return game.Players:GetUserThumbnailAsync(
                                v269.UserId,
                                Enum.ThumbnailType.HeadShot,
                                Enum.ThumbnailSize.Size100x100
                            )
                        end)
                        NewBounty.PlayerAvatar.Image = v275 or ""
                        NewBounty.Position = UDim2.fromScale(0.5, -1)
                        TweenService:Create(
                            NewBounty,
                            TweenInfo.new(0.4, Enum.EasingStyle.Elastic),
                            { Position = UDim2.fromScale(0.5, 0.13) }
                        ):Play()

                        local function v284() -- line: 1221
                            -- upvalues:
                            --  [1] TweenService (ref)
                            --  [2] NewBounty (copy)

                            TweenService:Create(
                                NewBounty,
                                TweenInfo.new(0.4, Enum.EasingStyle.Back),
                                { Position = UDim2.fromScale(0.5, -1) }
                            ):Play()
                        end

                        task.delay(3, v284)

                        return
                    end

                    if arg66 == "ExplodeRadius" then
                        local v285
                        v285, v270 = ...

                        for _ = 1, 15, 1 do
                            if v270 >= (Character.LowerTorso.Position - v285).magnitude then
                                local v291 = (1 - (Character.LowerTorso.Position - v285).magnitude / v270) * 2
                                local Humanoid_3 = Character.Humanoid
                                local v293 = v291 * math.random()
                                local v294 = v291 * math.random()
                                local New_28 = Vector3.new(v293, v294, v291 * math.random())
                                Humanoid_3.CameraOffset = New_28
                            end

                            task.wait()
                        end

                        local Humanoid_4 = Character.Humanoid
                        Humanoid_4.CameraOffset = Vector3.new(0, 0, 0)

                        return
                    end

                    if arg66 == "CartRide" then
                        local SeatPart = Character.Humanoid.SeatPart

                        if SeatPart then
                            if SeatPart:IsA("VehicleSeat") then
                                if SeatPart.Parent:FindFirstChild("RTWheel") then
                                    animationTrack_8:Play(0.1, 1, 0)

                                    while true do
                                        if Character.Humanoid.SeatPart ~= SeatPart then
                                            break
                                        end

                                        if SeatPart.Throttle == 1 then
                                            animationTrack_8:AdjustSpeed(1)
                                        elseif SeatPart.Throttle == -1 then
                                            animationTrack_8:AdjustSpeed(-1)
                                        else
                                            animationTrack_8:AdjustSpeed(0)
                                        end

                                        RunService.Heartbeat:wait()
                                    end

                                    animationTrack_8:Stop()

                                    return
                                end
                            end
                        end
                    else
                        local SeatPart_1

                        if arg66 == "Bicycling" then
                            SeatPart_1 = Character.Humanoid.SeatPart

                            if SeatPart_1 then
                                if SeatPart_1:IsA("VehicleSeat") then
                                    if SeatPart_1.Parent:FindFirstChild("BikeModel") then
                                        animationTrack_7:Play(0.1, 1, 0)

                                        while true do
                                            if Character.Humanoid.SeatPart ~= SeatPart_1 then
                                                break
                                            end

                                            if SeatPart_1.Throttle == 1 then
                                                animationTrack_7:AdjustSpeed(1)
                                            elseif SeatPart_1.Throttle == -1 then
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
                            local Highlight_4
                            local v324

                            if arg66 == "AddHighlightToItem" then
                                SeatPart_1, v324 = ...

                                if SeatPart_1 then
                                    if v324:FindFirstChild("Highlight") then
                                        v324.Highlight:Destroy()
                                    end

                                    local New_29 = Instance.new("Highlight")
                                    local FromRGB = Color3.fromRGB(255, 255, 255)
                                    New_29.OutlineColor = FromRGB
                                    New_29.Adornee = v324
                                    New_29.FillTransparency = 1
                                    New_29.OutlineTransparency = 1
                                    New_29.Parent = v324
                                    local New_30 = TweenInfo.new
                                    local v330 = TweenService
                                    New_30 = New_30(0.1)
                                    v330:Create(New_29, New_30, { OutlineTransparency = 0 }):Play()

                                    return
                                end

                                if v324:FindFirstChild("Highlight") then
                                    Highlight_4 = v324.Highlight
                                    local v333 = TweenService:Create(
                                        Highlight_4,
                                        TweenInfo.new(0.2),
                                        { OutlineTransparency = 1 }
                                    )
                                    v333:Play()
                                    v333.Completed:Wait()
                                    Highlight_4:Destroy()

                                    return
                                end
                            end

                            if arg66 == "AddSelectionToItem" then
                                Highlight_4, v324 = ...

                                if Highlight_4 then
                                    if v324:FindFirstChild("SelectionBox") == nil then
                                        local New_32 = Instance.new("SelectionBox")
                                        New_32.Name = "SelectionBox"
                                        New_32.LineThickness = 0.02
                                        local Green_1 = BrickColor.Green().Color
                                        New_32.Color3 = Green_1
                                        New_32.SurfaceTransparency = 0.75
                                        local Green_2 = BrickColor.Green().Color
                                        New_32.SurfaceColor3 = Green_2
                                        New_32.Adornee = v324
                                        New_32.Parent = v324
                                        local New_33 = Instance.new("BillboardGui")
                                        New_33.Name = "BillboardGui"
                                        New_33.AlwaysOnTop = true
                                        local New_34 = UDim2.new(3, 0, 3, 0)
                                        New_33.Size = New_34
                                        local New_35 = Instance.new("TextLabel")
                                        New_35.BackgroundTransparency = 1
                                        New_35.TextScaled = true
                                        New_35.Size = UDim2.new(1, 0, 1, 0)
                                        local v345 = MainModule_m.AddComma(v324.Price.Value)
                                        New_35.Text = "$" .. v345
                                        New_35.Font = Enum.Font.GothamBold
                                        New_35.TextStrokeColor3 = Color3.new(0, 0, 0)
                                        New_35.TextStrokeTransparency = 0
                                        New_35.TextColor3 = BrickColor.Green().Color
                                        New_35.Parent = New_33
                                        New_33.Parent = v324

                                        return
                                    end
                                elseif v324:FindFirstChild("SelectionBox") then
                                    v324.SelectionBox:Destroy()
                                    v324.BillboardGui:Destroy()

                                    return
                                end
                            elseif arg66 == "SelectionBoxAdd" then
                                Highlight_4, v324 = ...

                                if v324 then
                                    local v348 = Highlight_4:FindFirstChild("SelectionBox")

                                    if v348 == nil then
                                        v348 = false

                                        if Highlight_4.Parent.Name ~= "Apartment" then
                                            v348 = true
                                            local New_36 = Instance.new("BillboardGui")
                                            New_36.Name = "BillboardGui"
                                            New_36.AlwaysOnTop = true
                                            New_36.Size = UDim2.new(3, 0, 3, 0)
                                            local TextLabel_1 = Instance.new("TextLabel")
                                            TextLabel_1.BackgroundTransparency = 1
                                            TextLabel_1.TextScaled = true
                                            TextLabel_1.Size = UDim2.new(1, 0, 1, 0)
                                            local Parent_4 = Highlight_4.Parent.Name
                                            TextLabel_1.Text = Parent_4 .. "'s House"
                                            TextLabel_1.Font = Enum.Font.SourceSansItalic
                                            TextLabel_1.TextColor3 = Color3.new(1, 1, 1)
                                            TextLabel_1.Parent = New_36
                                            New_36.Parent = Highlight_4
                                        else
                                            local New_37 = Instance.new("BillboardGui")
                                            New_37.Name = "BillboardGui"
                                            New_37.AlwaysOnTop = true
                                            New_37.Size = UDim2.new(3, 0, 3, 0)
                                            local TextLabel_2 = Instance.new("TextLabel")
                                            TextLabel_2.BackgroundTransparency = 1
                                            TextLabel_2.TextScaled = true
                                            TextLabel_2.Size = UDim2.new(1, 0, 1, 0)
                                            local v361 = MainModule_m.AddComma(
                                                ReplicatedStorage.HouseRentValue.Value
                                            )
                                            TextLabel_2.Text = "Rent $" .. v361
                                            TextLabel_2.Font = Enum.Font.GothamBold
                                            TextLabel_2.TextStrokeColor3 = Color3.new(0, 0, 0)
                                            TextLabel_2.TextStrokeTransparency = 0
                                            TextLabel_2.TextColor3 = BrickColor.Green().Color
                                            TextLabel_2.Parent = New_37
                                            New_37.Parent = Highlight_4
                                        end

                                        local New_38 = Instance.new("SelectionBox")
                                        New_38.Name = "SelectionBox"
                                        New_38.LineThickness = 0.02
                                        local v364 = BrickColor.Red().Color
                                        v364 = v348 and v364 or BrickColor.Green().Color
                                        New_38.Color3 = v364
                                        New_38.SurfaceTransparency = 0.75
                                        v364 = BrickColor.Red().Color
                                        v364 = v348 and v364 or BrickColor.Green().Color
                                        New_38.SurfaceColor3 = v364
                                        New_38.Adornee = Highlight_4
                                        New_38.Parent = Highlight_4

                                        return
                                    end
                                else
                                    if Highlight_4:FindFirstChild("SelectionBox") then
                                        Highlight_4.SelectionBox:Destroy()
                                    end

                                    if Highlight_4:FindFirstChild("BillboardGui") then
                                        Highlight_4.BillboardGui:Destroy()

                                        return
                                    end
                                end
                            elseif arg66 == "CheckPlayerClose" then
                                if _G.GUN_COMBAT_TOGGLE then
                                    local Players_2 = workspace.Players
                                    local v365 = pairs
                                    local v366 = Players_2
                                    local v367
                                    v365, v367, v366 = v365(Players_2.GetChildren(v366))

                                    while true do
                                        task.wait()
                                        local v368 = v365
                                        local v369 = v367
                                        v368, v369 = v368(v369, v366)

                                        if not v368 then
                                            break
                                        end

                                        v366 = v368
                                        local v371 = Character
                                        local Humanoid_1 = v369:FindFirstChild("Humanoid")
                                        local Humanoid_2 = v369.Humanoid.Health
                                        local UpperTorso = v369:FindFirstChild("UpperTorso")
                                        local Magnitude = (v369.UpperTorso.Position - Character.UpperTorso.Position).magnitude

                                        if v369 ~= v371 and Humanoid_1 and Humanoid_2 > 0 and UpperTorso and Magnitude < 5 then
                                            MainGameEvent:FireServer("GunCombatToggle", true)

                                            return
                                        end
                                    end

                                    MainGameEvent:FireServer("GunCombatToggle", false)

                                    return
                                end

                                MainGameEvent:FireServer("GunCombatToggle", false)

                                return
                            else
                                if arg66 == "BOOMBOX" then
                                    local v379 = ...
                                    MainScreenGui.BoomboxFrame.TextButton.Activated:Connect(function() -- line: 1447
                                        -- upvalues:
                                        --  [1] MainGameEvent (ref)
                                        --  [2] MainScreenGui (ref)

                                        MainGameEvent:FireServer(
                                            "Boombox",
                                            MainScreenGui.BoomboxFrame.TextBox.Text
                                        )
                                    end)
                                    MainScreenGui.BoomboxFrame.TextButton2.Activated:Connect(function() -- line: 1451
                                        -- upvalues:
                                        --  [1] MainGameEvent (ref)

                                        MainGameEvent:FireServer("BoomboxStop")
                                    end)
                                    local BoomboxFrame = MainScreenGui.BoomboxFrame
                                    BoomboxFrame.Visible = true
                                    v379.Equipped:Connect(function() -- line: 1456
                                        -- upvalues:
                                        --  [1] MainScreenGui (ref)

                                        MainScreenGui.BoomboxFrame.Visible = true
                                    end)
                                    v379.Unequipped:Connect(function() -- line: 1460
                                        -- upvalues:
                                        --  [1] MainScreenGui (ref)

                                        MainScreenGui.BoomboxFrame.Visible = false
                                    end)

                                    return
                                end

                                if arg66 == "updateCrewStuff" then
                                    updateCrewStuff()

                                    return
                                end

                                if arg66 == "FireworkText" then
                                    if MainScreenGui:FindFirstChild("Fireworktext_") then
                                        return
                                    end

                                    local Fireworktext_TextBox = Instance.new("TextBox")
                                    Fireworktext_TextBox.Name = "Fireworktext_"
                                    local New_39 = UDim2.new(0, 300, 0, 50)
                                    Fireworktext_TextBox.Size = New_39
                                    local New_40 = Color3.new(1, 1, 1)
                                    Fireworktext_TextBox.BackgroundColor3 = New_40
                                    Fireworktext_TextBox.BorderSizePixel = 0
                                    local New_41 = Vector2.new(0.5, 0.5)
                                    Fireworktext_TextBox.AnchorPoint = New_41
                                    local New_42 = UDim2.new(0.5, 0, 0.5, 0)
                                    Fireworktext_TextBox.Position = New_42
                                    Fireworktext_TextBox.Text = "Write anything less than 40 characters"
                                    local New_43 = Instance.new("TextButton")
                                    local New_44 = Vector2.new(0.5, 0)
                                    New_43.AnchorPoint = New_44
                                    local New_45 = UDim2.new(0.5, 0, 1.25, 0)
                                    New_43.Position = New_45
                                    New_43.BorderSizePixel = 0
                                    local New_46 = UDim2.new(0.5, 0, 1, 0)
                                    New_43.Size = New_46
                                    New_43.Text = "CONFIRM"
                                    New_43.Font = Enum.Font.SourceSansSemibold
                                    New_43.TextSize = 30
                                    New_43.TextStrokeTransparency = 0
                                    local New_47 = Color3.new(1, 1, 1)
                                    New_43.TextColor3 = New_47
                                    local New_48 = Color3.new(0, 0, 0)
                                    New_43.TextStrokeColor3 = New_48
                                    local New_49 = Color3.new(0.333333, 1, 0.498039)
                                    New_43.BackgroundColor3 = New_49
                                    New_43.Parent = Fireworktext_TextBox
                                    local New_50 = Instance.new("UICorner")
                                    local New_51 = UDim.new(0.5, 0)
                                    New_50.CornerRadius = New_51
                                    New_50.Parent = New_43
                                    local Clone = New_50.Clone(New_50)
                                    Clone.Parent = Fireworktext_TextBox
                                    Fireworktext_TextBox.Parent = MainScreenGui
                                    Fireworktext_TextBox.Changed:Connect(function() -- line: 1500
                                        -- upvalues:
                                        --  [1] Fireworktext_TextBox (copy)

                                        Fireworktext_TextBox.Text = string.sub(
                                            Fireworktext_TextBox.Text,
                                            0,
                                            40
                                        )
                                    end)
                                    local Activated = New_43.Activated
                                    local v414 = false
                                    Activated:Connect(function() -- line: 1505
                                        -- upvalues:
                                        --  [1] MainGameEvent (ref)
                                        --  [2] Fireworktext_TextBox (copy)
                                        --  [3] v414 (ref)

                                        MainGameEvent:FireServer(
                                            "FireworkText",
                                            Fireworktext_TextBox.Text
                                        )
                                        v414 = true
                                    end)
                                    local v417

                                    repeat
                                        local Heartbeat = RunService.Heartbeat
                                        Heartbeat.wait(Heartbeat)
                                        v417 = "[Firework]"
                                    until Character:FindFirstChild(v417) == nil or v414 == true

                                    Fireworktext_TextBox:Destroy()

                                    return
                                elseif arg66 == "DropMoney" then
                                    if ... == false then
                                        MainScreenGui.WalletDrop.Visible = false
                                    else
                                        local Visible = MainScreenGui.WalletDrop.Visible
                                        MainScreenGui.WalletDrop.Visible = not Visible
                                    end

                                    if not _G.WalletDropConnections then
                                        _G.WalletDropConnections = true
                                        local v422 = false
                                        MainScreenGui.WalletDrop.TextButton.Activated:Connect(function() -- line: 1534
                                            -- upvalues:
                                            --  [1] v422 (ref)
                                            --  [2] MainGameEvent (ref)
                                            --  [3] MainScreenGui (ref)

                                            if v422 == false then
                                                v422 = true
                                                MainGameEvent:FireServer(
                                                    "DropMoney",
                                                    MainScreenGui.WalletDrop.TextBox.Text
                                                )
                                                task.wait(0.1)
                                                v422 = false
                                            end
                                        end)
                                    end
                                end
                            end
                        end
                    end
                end

                return
            end
        end)

        if _G.GUN_COMBAT_TOGGLE then
            MainScreenGui.GunCombatToggle.BackgroundColor3 = Color3.fromRGB(176, 255, 102)
        else
            MainScreenGui.GunCombatToggle.BackgroundColor3 = Color3.fromRGB(255, 108, 89)
        end

        MainScreenGui.GunCombatToggle.Activated:connect(function() -- line: 1555
            -- upvalues:
            --  [1] MainScreenGui (copy)

            _G.GUN_COMBAT_TOGGLE = not _G.GUN_COMBAT_TOGGLE

            if _G.GUN_COMBAT_TOGGLE then
                MainScreenGui.GunCombatToggle.BackgroundColor3 = Color3.fromRGB(176, 255, 102)

                return
            end

            MainScreenGui.GunCombatToggle.BackgroundColor3 = Color3.fromRGB(255, 108, 89)
        end)
        MainScreenGui.AmmoFrame:WaitForChild("Frame")
        Character.ChildAdded:connect(function(child_20: Instance) -- line: 1564
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] Character (copy)
            --  [3] MainScreenGui (copy)
            --  [4] ReplicatedStorage (copy)

            if child_20:IsA("Tool") then
                local v425 = MainModule_m.GunHold(Character)

                if v425 then
                    for _, val_10 in pairs(MainScreenGui.AmmoFrame.Frame:GetChildren()) do
                        if val_10:IsA("ImageLabel") then
                            val_10:Destroy()
                        end
                    end

                    local Value_1 = v425[1].MaxAmmo.Value

                    for index_3 = 1, Value_1 do
                        local v427 = ReplicatedStorage.AmmoG:Clone()
                        v427.Name = Value_1 + 1 - index_3
                        v427.Parent = MainScreenGui.AmmoFrame.Frame
                    end
                end
            end
        end)
        RunService:BindToRenderStep("GunAmmo", Enum.RenderPriority.Last.Value - 1, function() -- line: 1583
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] Character (copy)
            --  [3] MainScreenGui (copy)
            --  [4] LocalPlayer (copy)

            local v429 = MainModule_m.GunHold(Character)

            if v429 then
                if MainScreenGui.AmmoFrame.Visible == false then
                    MainScreenGui.AmmoFrame.Visible = true
                end

                if v429[1] then
                    local Value_2 = v429[1].Ammo.Value

                    if LocalPlayer.DataFolder.Inventory:FindFirstChild(v429[1].Name) then
                        local _ = LocalPlayer.DataFolder.Inventory[v429[1].Name].Value
                    end

                    MainScreenGui.AmmoFrame.AmmoText.Text = "\226\136\158"

                    for index_4 = 1, v429[1].MaxAmmo.Value do
                        if Value_2 >= index_4 then
                            MainScreenGui.AmmoFrame.Frame[tostring(index_4)].ImageColor3 = Color3.fromRGB(
                                255,
                                255,
                                255
                            )
                        else
                            MainScreenGui.AmmoFrame.Frame[tostring(index_4)].ImageColor3 = Color3.fromRGB(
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
        local v432 = _G
        local v433 = _G.TimerMoney

        if not v433 then
            v433 = tick()
        end

        v432.TimerMoney = v433
        Character:WaitForChild("Humanoid")
        local t_41 = { Timer = nil, Time = 0 }
        local g_tick = tick()
        t_41.Timer = g_tick
        local v434 = false
        v433 = false
        local NoJumpCooldown = LocalPlayer.DataFolder.Information:FindFirstChild("NoJumpCooldown")

        if NoJumpCooldown then
            v433 = NoJumpCooldown.Value
            NoJumpCooldown.Changed:Connect(function(arg69) -- line: 1620
                -- upvalues:
                --  [1] v433 (ref)

                v433 = arg69
            end)
        end

        Character.Humanoid.Jumping:connect(function() -- line: 1624
            -- upvalues:
            --  [1] v433 (ref)
            --  [2] t_41 (copy)
            --  [3] v434 (ref)

            if v433 then
                return
            end

            if tick() - t_41.Timer > 2 then
                t_41.Time = 0
            end

            t_41.Time += 1
            t_41.Timer = tick()

            if t_41.Time > 4 and v434 == false then
                v434 = true
                task.wait(1.5)
                v434 = false
            end
        end)
        local PepperSprayBlur_1 = game.Lighting.PepperSprayBlur
        PepperSprayBlur_1.Enabled = false
        local ProximityPrompt = Instance.new("ProximityPrompt")
        ProximityPrompt.ActionText = "Pick"
        ProximityPrompt.ObjectText = "Snowball"
        ProximityPrompt.HoldDuration = 1
        ProximityPrompt.KeyboardKeyCode = Enum.KeyCode.Q
        local v442 = false
        ProximityPrompt.Triggered:connect(function() -- line: 1644
            -- upvalues:
            --  [1] v442 (ref)
            --  [2] MainGameEvent (copy)

            if v442 == false then
                v442 = true
                MainGameEvent:FireServer("fgwge")
                task.wait(2)
                v442 = false
            end
        end)

        local _ = function(arg70, arg71) --[[ setAimCursor ]] -- line: 1652
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] mouse (copy)
            --  [3] animationTrack_1 (copy)

            pcall(function() -- line: 1653
                -- upvalues:
                --  [1] MainScreenGui (ref)
                --  [2] arg70 (copy)
                --  [3] mouse (ref)
                --  [4] animationTrack_1 (ref)
                --  [5] arg71 (copy)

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

                if arg70 then
                    _G.Aimed = true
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
                    MainScreenGui.Aim.Visible = if not arg71 then false else true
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

                    mouse.Icon = if not arg71 then "" else "rbxassetid://33410686"

                    if animationTrack_1.IsPlaying then
                        animationTrack_1:Stop()
                        _G.UpdateAimed(false)
                    end
                end
            end)
        end

        _G.MobileShiftLock = false
        MainScreenGui.Crew.BottomLeft.Frame.MouseLock.Activated:connect(function() -- line: 1723
            -- upvalues:
            --  [1] v22 (ref)

            v22 = not v22
            _G.MobileShiftLock = v22
            _G.UpdateAimed(v22)
        end)
        Character:FindFirstChildOfClass("Humanoid")
        local v445 = false
        local now_6 = nil
        local now_7 = nil
        RunService.Heartbeat:connect(function() -- line: 1738
            -- upvalues:
            --  [1] BodyEffects (copy)
            --  [2] Character (copy)
            --  [3] v31 (ref)
            --  [4] MainScreenGui (copy)
            --  [5] v442 (ref)
            --  [6] ProximityPrompt (copy)
            --  [7] v19 (ref)
            --  [8] v434 (ref)
            --  [9] LocalPlayer (copy)
            --  [10] now_6 (ref)
            --  [11] MainGameEvent (copy)
            --  [12] ReplicatedStorage (copy)
            --  [13] animationTrack_5 (copy)
            --  [14] MainModule_m (copy)
            --  [15] CurrentCamera (copy)
            --  [16] mouse (copy)
            --  [17] now_7 (ref)
            --  [18] v22 (ref)
            --  [19] animationTrack_1 (copy)
            --  [20] v445 (ref)
            --  [21] StarterGui (copy)

            local v448 = 16
            local v449 = 50

            if
                not BodyEffects.Attacking.Value
                and Character:FindFirstChild("[Knife]")
                and not BodyEffects.Reload.Value
            then
                v449 += 10
                v448 += 5
            end

            if BodyEffects.Movement:FindFirstChild("SuperSpeed") then
                v448 = 70
            end

            if BodyEffects.Movement:FindFirstChild("HighJump") then
                v449 = 75
            end

            local Head = Character:FindFirstChild("Head")

            if v31 or Head and Head:FindFirstChild("GOT_PEPPER_SPRAY") then
                v448 *= 0.4
            end

            if Head and Head:FindFirstChild("GOT_PEPPER_SPRAY") then
                if MainScreenGui.PepperSpray.Visible == false then
                    MainScreenGui.PepperSpray.Visible = true
                    game.Lighting.PepperSprayBlur.Enabled = true
                end

                local v451 = tick() / 2 % 1
                MainScreenGui.PepperSpray.BackgroundTransparency = 0.6 + v451 * 0.2
                local PepperSpray = MainScreenGui.PepperSpray
                local color_3 = Color3.fromRGB(255, 33, 33)
                local v452 = Color3.fromRGB(255, 120, 75)
                PepperSpray.BackgroundColor3 = color_3:Lerp(v452, v451)
                local v453 = tick() * 10
                local PepperSprayBlur = game.Lighting.PepperSprayBlur
                v452 = math.floor(v453 / 6) % 2 == 0 and v453 % 6 or 6 - v453 % 6
                PepperSprayBlur.Size = 8 + v452
            elseif MainScreenGui.PepperSpray.Visible == true then
                MainScreenGui.PepperSpray.Visible = false
                game.Lighting.PepperSprayBlur.Enabled = false
            end

            if Character.Humanoid.Health < 55 then
                v448 *= 0.8
            end

            if BodyEffects.Grabbed.Value ~= nil then
                v448 -= 4
            end

            if Character.Humanoid.FloorMaterial == Enum.Material.Snow and v442 == false and v31 == true then
                ProximityPrompt.Parent = Character
            else
                ProximityPrompt.Parent = nil
            end

            if
                not v31
                and v19
                and Character.Humanoid.Health > 55
                and Character.Humanoid.MoveDirection.magnitude > 0
                and BodyEffects["K.O"].Value == false
                and BodyEffects.Movement:FindFirstChild("NoWalkSpeed") == nil
                and BodyEffects.Movement:FindFirstChild("ReduceWalk") == nil
                and BodyEffects.Movement:FindFirstChild("NoJumping") == nil
                and BodyEffects:FindFirstChild("Block") == nil
                and BodyEffects.Attacking.Value ~= true
            then
                if not (if BodyEffects:findFirstChild("Symbiote") and BodyEffects.Symbiote.Value == false then true else false) then
                    v448 += 6

                    if BodyEffects.Movement:findFirstChild("SuperSpeed") then
                        v448 += 30
                    end

                    if BodyEffects.Movement:findFirstChild("FastSprint") then
                        v448 += 9
                    end
                end
            end

            if BodyEffects:FindFirstChild("Block") then
                v448 = 5
            end

            if BodyEffects["K.O"].Value == true or BodyEffects.Movement:FindFirstChild(
                "NoWalkSpeed"
            ) then
                v448 = 0
            end

            if BodyEffects.Movement:FindFirstChild("HulkJump") then
                v449 = 90
            end

            if BodyEffects["K.O"].Value == true or BodyEffects.Movement:FindFirstChild("NoJumping") or v434 then
                v449 = 0
            end

            if BodyEffects.Movement:FindFirstChild("ReduceWalk") or BodyEffects.Reload.Value == true then
                v448 -= 9
            end

            if
                LocalPlayer.DataFolder.Information.Sprint.Value == true
                and Character.Humanoid.MoveDirection.magnitude > 0
                and BodyEffects["K.O"].Value == false
                and BodyEffects.Movement:FindFirstChild("NoWalkSpeed") == nil
                and BodyEffects:FindFirstChild("Block") == nil
                and not v31
                and BodyEffects.Reload.Value ~= true
                and BodyEffects.Attacking.Value ~= true
            then
                v448 = math.max(v448, 22)
            end

            if Character:FindFirstChild("Parachute-BattleRoyale") then
                v448 = 65

                if workspace.Gravity > 150 then
                    workspace.Gravity = 5
                end

                if tick() - (now_6 or math.huge) >= 0.5 then
                    now_6 = tick()

                    if workspace:FindPartOnRayWithWhitelist(
                        Ray.new(
                            Character.HumanoidRootPart.Position,
                            (Vector3.new(0, -5 * Character.HumanoidRootPart.Size.Y, 0))
                        ),
                        { workspace.MAP }
                    ) then
                        MainGameEvent:FireServer("RemoveParachute")
                    end
                end
            elseif workspace.Gravity < 150 then
                workspace.Gravity = 196.2
            end

            local maximum = math.max(0, v448)
            _G.CurrentWS = maximum
            Character.Humanoid.WalkSpeed = maximum
            Character.Humanoid.JumpPower = math.max(0, v449)
            MainScreenGui.Bar.Energy.bar.Size = UDim2.new(
                BodyEffects.Defense.Value / 100 * 0.95,
                0,
                0.83,
                0
            )
            MainScreenGui.Bar.Armor.bar.Size = UDim2.new(
                BodyEffects.Armor.Value / ReplicatedStorage.MaxArmor.Value * 0.95,
                0,
                0.83,
                0
            )
            MainScreenGui.Bar.Armor.firebar.Size = UDim2.new(
                BodyEffects.FireArmor.Value / ReplicatedStorage.MaxArmor.Value * 0.95,
                0,
                0.83,
                0
            )
            MainScreenGui.Bar.HP.bar.Size = UDim2.new(
                Character.Humanoid.Health / Character.Humanoid.MaxHealth * 0.95,
                0,
                0.83,
                0
            )
            local floorValue_1 = math.floor(Character.Humanoid.Health)
            v449 = math.floor(Character.Humanoid.MaxHealth)
            v448 = math.floor(ReplicatedStorage.MaxArmor.Value)
            local floorValue_2 = math.floor(BodyEffects.Armor.Value)
            MainScreenGui.Bar.HP.TextLabel.Text = tostring(floorValue_1 .. "/" .. v449)
            MainScreenGui.Bar.Armor.TextLabel.Text = tostring(floorValue_2 .. "/" .. v448)

            if v31 then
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

            local v460 = MainModule_m.GunHold(Character)
            _G.HoldGunBool = v460

            if v460 and BodyEffects:FindFirstChild("Block") == nil then
                local v461 = if not _G.MobileShiftLock then mouse.Hit.p else CurrentCamera.CFrame.p + CurrentCamera.CFrame.LookVector * 60

                if tick() - (now_7 or math.huge) >= 0.05 then
                    now_7 = tick()
                    MainGameEvent:FireServer("FluxedChannel", v461)
                end

                if MainModule_m.IsMobile() then
                    MainScreenGui.ShootButton.Visible = true
                end

                if v22 then
                    local v462 = nil
                    local v463 = true
                    pcall(function() -- line: 1653
                        -- upvalues:
                        --  [1] MainScreenGui (ref)
                        --  [2] v463 (copy)
                        --  [3] mouse (ref)
                        --  [4] animationTrack_1 (ref)
                        --  [5] v462 (copy)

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

                        if v463 then
                            _G.Aimed = true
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
                            MainScreenGui.Aim.Visible = if not v462 then false else true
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

                            mouse.Icon = if not v462 then "" else "rbxassetid://33410686"

                            if animationTrack_1.IsPlaying then
                                animationTrack_1:Stop()
                                _G.UpdateAimed(false)
                            end
                        end
                    end)
                else
                    local v466 = true
                    local v467 = false
                    pcall(function() -- line: 1653
                        -- upvalues:
                        --  [1] MainScreenGui (ref)
                        --  [2] v467 (copy)
                        --  [3] mouse (ref)
                        --  [4] animationTrack_1 (ref)
                        --  [5] v466 (copy)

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

                        if v467 then
                            _G.Aimed = true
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
                            MainScreenGui.Aim.Visible = if not v466 then false else true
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

                            mouse.Icon = if not v466 then "" else "rbxassetid://33410686"

                            if animationTrack_1.IsPlaying then
                                animationTrack_1:Stop()
                                _G.UpdateAimed(false)
                            end
                        end
                    end)
                end

                MainScreenGui.GunCombatToggle.Visible = false
            else
                MainScreenGui.GunCombatToggle.Visible = false
                MainScreenGui.ShootButton.Visible = false
                local v470 = false
                local v471 = nil
                pcall(function() -- line: 1653
                    -- upvalues:
                    --  [1] MainScreenGui (ref)
                    --  [2] v470 (copy)
                    --  [3] mouse (ref)
                    --  [4] animationTrack_1 (ref)
                    --  [5] v471 (copy)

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

                    if v470 then
                        _G.Aimed = true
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
                        MainScreenGui.Aim.Visible = if not v471 then false else true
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

                        mouse.Icon = if not v471 then "" else "rbxassetid://33410686"

                        if animationTrack_1.IsPlaying then
                            animationTrack_1:Stop()
                            _G.UpdateAimed(false)
                        end
                    end
                end)
            end

            if tick() - _G.TimerMoney > 360 then
                _G.TimerMoney = tick()
                MainGameEvent:FireServer("TimerMoney")
            end

            if MainModule_m.IsMobile() then
                if
                    Character:FindFirstChild("Combat")
                    or Character:FindFirstChild("[Pitchfork]")
                    or Character:FindFirstChild("[Knife]")
                    or Character:FindFirstChild("[Bat]")
                    or Character:FindFirstChild("[Shovel]")
                    or Character:FindFirstChild("[SledgeHammer]")
                    or Character:FindFirstChild("[StopSign]")
                    or Character:FindFirstChild("[Katana]")
                then
                    MainScreenGui.ChargeButton.Visible = true
                else
                    MainScreenGui.ChargeButton.Visible = false
                end

                if Character:FindFirstChild("[Taser]") then
                    MainScreenGui.TaseButton.Visible = true
                else
                    MainScreenGui.TaseButton.Visible = false
                end

                if v445 == false then
                    v445 = true
                    StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
                end
            elseif v445 then
                v445 = false
                StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
            end

            if _G.Snowing and _G.Reduce_Lag ~= true then
                if _G.SnowingDebug == nil then
                    _G.SnowingDebug = tick()
                end

                local v476 = _G.SnowBlock

                if v476 == nil then
                    v476 = ReplicatedStorage.SnowBlock:Clone()
                    v476.Parent = workspace.Ignored
                    _G.SnowBlock = v476
                end

                v476.CFrame = CFrame.new(CurrentCamera.CFrame.p) + Vector3.new(0, 10, 0) + CurrentCamera.CFrame.lookVector * Vector3.new(3, 0, 3)

                if tick() - _G.SnowingDebug > 0.8 then
                    local P_2 = CurrentCamera.CFrame.p
                    local v479 = workspace:FindPartOnRayWithWhitelist(
                        Ray.new(Vector3.new(P_2.x, 250, P_2.z), (Vector3.new(0, P_2.y - 250, 0))),
                        { workspace.MAP }
                    )

                    if v479 then
                        if v479.Material ~= Enum.Material.Grass then
                            v476.ParticleEmitter.Enabled = false
                            game.Lighting.SnowBlur.Enabled = false
                        else
                            game.Lighting.SnowBlur.Enabled = true
                            v476.ParticleEmitter.Enabled = true
                        end
                    else
                        game.Lighting.SnowBlur.Enabled = true
                        v476.ParticleEmitter.Enabled = true
                    end

                    _G.SnowingDebug = tick()
                end
            end
        end)
        BodyEffects.ChildAdded:connect(function(child_21: Instance) -- line: 1943
            -- upvalues:
            --  [1] CurrentCamera (copy)
            --  [2] Character (copy)

            if
                child_21.Name == "CharCam"
                and child_21.Value ~= nil
                and child_21.Value:findFirstChild("Humanoid")
            then
                CurrentCamera.CameraSubject = child_21.Value.Humanoid
                child_21.Value.Changed:connect(function() -- line: 1946
                    -- upvalues:
                    --  [1] child_21 (copy)
                    --  [2] CurrentCamera (ref)
                    --  [3] Character (ref)

                    if child_21.Value.Parent == nil then
                        child_21:Destroy()
                        CurrentCamera.CameraSubject = Character.Humanoid
                    end
                end)
            end
        end)
        BodyEffects.ChildRemoved:connect(function(child_22: Instance) -- line: 1954
            -- upvalues:
            --  [1] CurrentCamera (copy)
            --  [2] Character (copy)

            if child_22.Name == "CharCam" then
                CurrentCamera.CameraSubject = Character.Humanoid
            end
        end)
        local v481 = false
        MainScreenGui.ChargeButton.Activated:connect(function() -- line: 1960
            -- upvalues:
            --  [1] v481 (ref)
            --  [2] MainGameEvent (copy)

            if v481 == false then
                v481 = true
                MainGameEvent:FireServer("ChargeButton")
                wait(0.5)
                v481 = false
            end
        end)
        MainScreenGui.ShootButton.Activated:connect(function() -- line: 1968
            -- upvalues:
            --  [1] v481 (ref)
            --  [2] MainGameEvent (copy)

            if v481 == false then
                v481 = true
                MainGameEvent:FireServer("ShootButton")
                wait()
                v481 = false
            end
        end)
        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
        local Crew = MainScreenGui.Crew.BottomLeft.Frame.Crew
        local CloseJoin = MainScreenGui.Crew.CrewJoin.CloseJoin
        closeTop25Button = MainScreenGui.Crew.Top50.CloseButton
        local Image = MainScreenGui.Crew.ImageLabel.Image
        local CrewJoin = MainScreenGui.Crew.CrewJoin
        local Current = MainScreenGui.Crew.Current
        local CloseCurrent = MainScreenGui.Crew.Current.CloseCurrent
        local LeaveCrew = MainScreenGui.Crew.Current.LeaveCrew

        function openCrewUI() -- line: 1986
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

        function closeCrewUI() -- line: 2002
            -- upvalues:
            --  [1] CrewJoin (copy)
            --  [2] Current (copy)

            CrewJoin.Visible = false
            Current.Visible = false
            Current.Parent.TopButton.Visible = false
            Current.Parent.CurrentButton.Visible = false
            CrewJoin.Parent.Top50.Visible = false
        end

        function updateCrewStuff() -- line: 2009
            -- upvalues:
            --  [1] CrewJoin (copy)
            --  [2] Current (copy)
            --  [3] Players (copy)
            --  [4] MainModule_m (copy)
            --  [5] LocalPlayer (copy)
            --  [6] Image (copy)

            CrewJoin.Visible = false
            Current.Visible = true
            Current.Parent.TopButton.Visible = true
            Current.Parent.CurrentButton.Visible = true
            local ScrollingFrame_1 = Current.ScrollingFrame

            for _, child_5 in ipairs(ScrollingFrame_1:GetChildren()) do
                if child_5:IsA("Frame") then
                    child_5:Destroy()
                end
            end

            for _, val_11 in ipairs(Players:GetPlayers()) do
                pcall(function() -- line: 2021
                    -- upvalues:
                    --  [1] MainModule_m (ref)
                    --  [2] LocalPlayer (ref)
                    --  [3] val_11 (copy)
                    --  [4] Current (ref)
                    --  [5] ScrollingFrame_1 (copy)

                    if MainModule_m.CheckTeam(LocalPlayer, val_11, true) then
                        local v484 = Current.TemplateHolder:Clone()
                        v484.Visible = true
                        local Template_1 = v484.Template
                        Template_1.Visible = true
                        Template_1.PlrName.Text = val_11.Name
                        Template_1.Icon.Image = "rbxthumb://type=AvatarHeadShot&id=" .. val_11.UserId .. "&w=150&h=150"
                        v484.Parent = ScrollingFrame_1
                    end
                end)
            end

            local v485 = MainModule_m.GetGroupInfo(LocalPlayer)

            if v485 then
                Current.GroupIcon.Image = v485.EmblemUrl
                Current.Frame.GroupID.Text = tostring(v485.Id)
                Current.Frame.GroupName.Text = v485.Name

                return
            end

            Current.GroupIcon.Image = Image
            Current.Frame.GroupID.Text = ""
            Current.Frame.GroupName.Text = ""
        end

        local v486 = MainModule_m.GetGroupInfo(LocalPlayer)

        if v486 then
            Current.GroupIcon.Image = v486.EmblemUrl
            Current.Frame.GroupID.Text = tostring(v486.Id)
            Current.Frame.GroupName.Text = v486.Name
        else
            Current.GroupIcon.Image = Image
            Current.Frame.GroupID.Text = ""
            Current.Frame.GroupName.Text = ""
        end

        Crew.MouseButton1Click:Connect(function() -- line: 2058
            -- upvalues:
            --  [1] CrewJoin (copy)
            --  [2] Current (copy)

            if CrewJoin.Visible or Current.Visible then
                closeCrewUI()

                return
            end

            openCrewUI()
        end)
        Current.Parent.TopButton.MouseButton1Click:Connect(function() -- line: 2065
            -- upvalues:
            --  [1] Current (copy)
            --  [2] CrewJoin (copy)

            Current.Visible = false
            CrewJoin.Parent.Top50.Visible = true
        end)
        Current.Parent.CurrentButton.MouseButton1Click:Connect(function() -- line: 2069
            -- upvalues:
            --  [1] Current (copy)
            --  [2] CrewJoin (copy)

            Current.Visible = true
            CrewJoin.Parent.Top50.Visible = false
        end)
        CloseJoin.MouseButton1Click:Connect(function() -- line: 2073
            closeCrewUI()
        end)
        closeTop25Button.MouseButton1Click:Connect(function() -- line: 2076
            closeCrewUI()
        end)
        CloseCurrent.MouseButton1Click:Connect(function() -- line: 2079
            closeCrewUI()
        end)
        LeaveCrew.MouseButton1Click:Connect(function() -- line: 2082
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] LocalPlayer (copy)
            --  [3] MainGameEvent (copy)
            --  [4] Current (copy)
            --  [5] Image (copy)
            --  [6] CrewJoin (copy)

            if MainModule_m.CheckInCrew(LocalPlayer) then
                MainGameEvent:FireServer("LeaveCrew")
                Current.GroupIcon.Image = Image
                Current.Frame.GroupID.Text = ""
                Current.Frame.GroupName.Text = ""
                closeCrewUI()
                CrewJoin.Visible = true
            end
        end)
        CrewJoin.TypeHolder.TextBox.FocusLost:Connect(function(arg74) -- line: 2092
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] LocalPlayer (copy)
            --  [3] MainGameEvent (copy)
            --  [4] CrewJoin (copy)

            if arg74 and not MainModule_m.CheckInCrew(LocalPlayer) then
                MainGameEvent:FireServer("JoinCrew", CrewJoin.TypeHolder.TextBox.Text)
            end
        end)

        local function loadPlayerGroups() -- line: 2097
            -- upvalues:
            --  [1] CrewJoin (copy)
            --  [2] GroupService (copy)
            --  [3] LocalPlayer (copy)
            --  [4] MainGameEvent (copy)

            local ScrollingFrame_2 = CrewJoin.ScrollingFrame
            local Template_2 = ScrollingFrame_2.Template
            Template_2.Visible = false

            for _, child_6 in ipairs(ScrollingFrame_2:GetChildren()) do
                if child_6:IsA("Frame") and child_6 ~= Template_2 then
                    child_6:Destroy()
                end
            end

            local Success, Result = pcall(function() -- line: 2106
                -- upvalues:
                --  [1] GroupService (ref)
                --  [2] LocalPlayer (ref)

                return GroupService:GetGroupsAsync(LocalPlayer.UserId)
            end)

            if Success and Result then
                for _, val_12 in ipairs(Result) do
                    local v488 = Template_2:Clone()
                    v488.Parent = ScrollingFrame_2
                    v488.Visible = true
                    v488.GroupIcon.Image = "rbxthumb://type=GroupIcon&id=" .. val_12.Id .. "&w=150&h=150"
                    v488.GroupName.Text = val_12.Name
                    v488.ID.Text = tostring(val_12.Id)
                    v488.ImageButton.MouseButton1Click:Connect(function() -- line: 2119
                        -- upvalues:
                        --  [1] MainGameEvent (ref)
                        --  [2] val_12 (copy)

                        MainGameEvent:FireServer("JoinCrew", val_12.Id)
                    end)
                end
            end
        end

        local ScrollingFrame_3 = MainScreenGui.Crew.Top50.ScrollingFrame
        local Template_3 = ScrollingFrame_3.Template

        local function clearCrewRows() -- line: 2127
            -- upvalues:
            --  [1] ScrollingFrame_3 (copy)
            --  [2] Template_3 (copy)

            for _, child_7 in ipairs(ScrollingFrame_3:GetChildren()) do
                if child_7:IsA("Frame") and child_7.Name == Template_3.Name and child_7 ~= Template_3 then
                    child_7:Destroy()
                end
            end
        end

        local function fetchCrewLeaderboard() -- line: 2134
            -- upvalues:
            --  [1] ReplicatedStorage (copy)

            local GameRemoteFunction = ReplicatedStorage.GameRemotes:FindFirstChild(
                "GameRemoteFunction"
            )

            if not GameRemoteFunction then
                return nil
            end

            local v491 = nil
            local Success_1, Result_1 = pcall(function() -- line: 2140
                -- upvalues:
                --  [1] v491 (ref)
                --  [2] GameRemoteFunction (copy)

                v491 = GameRemoteFunction:InvokeServer("GetCrewTopLeaderboard")
            end)

            if not Success_1 then
                warn("Error invoking GameRemoteFunction: " .. tostring(Result_1))

                return nil
            end

            if typeof(v491) ~= "table" then
                warn("MainRemoteFunction did not return a table. Received:", (typeof(v491)))

                return nil
            end

            return v491
        end

        local function GetDaysRemainingInMonth() -- line: 2154
            local date = os.date("*t")

            return os.date("%d", os.time({ year = date.year, month = date.month + 1, day = 0 })) - date.day
        end

        local function refreshCrewLeaderboard() -- line: 2164
            -- upvalues:
            --  [1] clearCrewRows (copy)
            --  [2] fetchCrewLeaderboard (copy)
            --  [3] refreshCrewLeaderboard (copy)
            --  [4] GetDaysRemainingInMonth (copy)
            --  [5] MainScreenGui (copy)
            --  [6] Template_3 (copy)
            --  [7] GroupService (copy)
            --  [8] ScrollingFrame_3 (copy)

            clearCrewRows()
            local v494 = fetchCrewLeaderboard()

            if not v494 then
                task.delay(1, refreshCrewLeaderboard)

                return
            end

            local v495 = GetDaysRemainingInMonth()

            if v495 ~= nil then
                local DaysTillResetLabel = MainScreenGui.Crew.Top50:FindFirstChild(
                    "DaysTillResetLabel"
                )

                if DaysTillResetLabel and DaysTillResetLabel:IsA("TextLabel") then
                    DaysTillResetLabel.Text = "Days till reset: " .. tostring(v495)
                else
                    warn("DaysTillResetLabel not found or is not a TextLabel.")
                end
            end

            for _, val_13 in ipairs(v494) do
                local v496 = val_13[1]
                local v497 = val_13[3]
                local v498 = val_13[2]
                local v499 = Template_3:Clone()
                v499.Visible = true

                if v499:FindFirstChild("GroupId") and v499.GroupId:IsA("TextLabel") then
                    v499.GroupId.Text = tostring(v496)
                end

                if v499:FindFirstChild("Amount") and v499.Amount:IsA("TextLabel") then
                    v499.Amount.Text = tostring(v498)
                end

                task.spawn(function() -- line: 2193
                    -- upvalues:
                    --  [1] GroupService (ref)
                    --  [2] v496 (copy)
                    --  [3] v499 (copy)

                    local Success_2, Result_2 = pcall(function() -- line: 2194
                        -- upvalues:
                        --  [1] GroupService (ref)
                        --  [2] v496 (ref)

                        return GroupService:GetGroupInfoAsync(v496)
                    end)

                    if Success_2 and Result_2 then
                        if v499:FindFirstChild("GroupIcon") and v499.GroupIcon:IsA("ImageLabel") then
                            v499.GroupIcon.Image = "rbxthumb://type=GroupIcon&id=" .. v496 .. "&w=150&h=150"
                        end

                        if v499:FindFirstChild("GroupName") and v499.GroupName:IsA("TextLabel") then
                            v499.GroupName.Text = Result_2.Name
                        end
                    end
                end)

                if v497 == 1 and v499:FindFirstChild("1") and v499["1"]:IsA("Frame") then
                    v499["1"].Visible = true
                elseif v497 == 2 and v499:FindFirstChild("2") and v499["2"]:IsA("Frame") then
                    v499["2"].Visible = true
                elseif v497 == 3 and v499:FindFirstChild("3") and v499["3"]:IsA("Frame") then
                    v499["3"].Visible = true
                end

                v499.LayoutOrder = v497
                v499.Parent = ScrollingFrame_3
            end
        end

        task.delay(2, function() -- line: 2220
            -- upvalues:
            --  [1] refreshCrewLeaderboard (copy)

            refreshCrewLeaderboard()
            task.spawn(function() -- line: 2222
                -- upvalues:
                --  [1] refreshCrewLeaderboard (ref)

                while true do
                    if not wait(30) then
                        break
                    end

                    refreshCrewLeaderboard()
                end
            end)
        end)
        CrewJoin.Refresh.MouseButton1Click:Connect(loadPlayerGroups)
        loadPlayerGroups()
        MainGameEvent.OnClientEvent:Connect(function(arguments_1) -- line: 2230
            if arguments_1 == "updateCrewStuff" then
                updateCrewStuff()
            end
        end)
        MainScreenGui:WaitForChild("AnimationPack")
        MainScreenGui.AnimationPack.Visible = true
        MainScreenGui.AnimationPack.Activated:Connect(function() -- line: 2237
            -- upvalues:
            --  [1] MainScreenGui (copy)

            MainScreenGui.AnimationPack.ScrollingFrame.Visible = true
            MainScreenGui.AnimationPack.CloseButton.Visible = true
            MainScreenGui.AnimationPlusPack.Position = UDim2.new(-1, 0, 0.5, 12)
        end)
        MainScreenGui.AnimationPack.CloseButton.Activated:Connect(function() -- line: 2242
            -- upvalues:
            --  [1] MainScreenGui (copy)

            MainScreenGui.AnimationPack.ScrollingFrame.Visible = false
            MainScreenGui.AnimationPack.CloseButton.Visible = false
            MainScreenGui.AnimationPlusPack.Position = UDim2.new(0, 0, 0.5, 12)
        end)
        AnimationPackDebounce = false

        for _, child_8 in pairs(MainScreenGui.AnimationPack.ScrollingFrame:GetChildren()) do
            if child_8:IsA("TextButton") then
                child_8.Activated:connect(function() -- line: 2251
                    -- upvalues:
                    --  [1] MainGameEvent (copy)
                    --  [2] child_8 (copy)

                    if AnimationPackDebounce == false then
                        AnimationPackDebounce = true
                        MainGameEvent:FireServer("AnimationPack", child_8.Text)
                        wait(0.2)
                        AnimationPackDebounce = false
                    end
                end)
            end
        end

        MainScreenGui:WaitForChild("AnimationPlusPack")
        MainScreenGui.AnimationPlusPack.Visible = true
        MainScreenGui.AnimationPlusPack.Activated:connect(function() -- line: 2263
            -- upvalues:
            --  [1] MainScreenGui (copy)

            MainScreenGui.AnimationPlusPack.ScrollingFrame.Visible = true
            MainScreenGui.AnimationPlusPack.CloseButton.Visible = true
            MainScreenGui.AnimationPack.Position = UDim2.new(-1, 0, 0.5, -12)
        end)
        MainScreenGui.AnimationPlusPack.CloseButton.Activated:connect(function() -- line: 2268
            -- upvalues:
            --  [1] MainScreenGui (copy)

            MainScreenGui.AnimationPlusPack.ScrollingFrame.Visible = false
            MainScreenGui.AnimationPlusPack.CloseButton.Visible = false
            MainScreenGui.AnimationPack.Position = UDim2.new(0, 0, 0.5, -12)
        end)
        AnimationPackDebounce = false

        for _, child_9 in pairs(MainScreenGui.AnimationPlusPack.ScrollingFrame:GetChildren()) do
            if child_9:IsA("TextButton") then
                child_9.Activated:connect(function() -- line: 2277
                    -- upvalues:
                    --  [1] MainGameEvent (copy)
                    --  [2] child_9 (copy)

                    if AnimationPackDebounce == false then
                        AnimationPackDebounce = true
                        MainGameEvent:FireServer("AnimationPlusPack", child_9.Text)
                        wait(0.2)
                        AnimationPackDebounce = false
                    end
                end)
            end
        end

        if _G.CameraFOV and tonumber(_G.CameraFOV) then
            CurrentCamera.FieldOfView = _G.CameraFOV
        end

        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.FOV.TextButton.Activated:connect(function() -- line: 2293
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] CurrentCamera (copy)

            local Text = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.FOV.IDBox.Text

            if Text and tonumber(Text) then
                local clampedValue = math.clamp(tonumber(Text), 70, 120)
                CurrentCamera.FieldOfView = clampedValue
                game.ReplicatedStorage.Remotes.FovRemote:FireServer(CurrentCamera.FieldOfView)
                _G.CameraFOV = clampedValue
            end
        end)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 2304
                -- upvalues:
                --  [1] MainScreenGui (copy)
                --  [2] MainGameEvent (copy)
                --  [3] TweenService (copy)

                local TextButton = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.TextButton
                TextButton.Active = false
                local DataFolder = game.Players.LocalPlayer:FindFirstChild("DataFolder")

                if not DataFolder then
                    warn(">> Datafolder not found for player.")
                    TextButton.Active = true

                    return
                end

                local Information = DataFolder:FindFirstChild("Information")

                if not Information then
                    warn(">> Data information not found for player.")
                    TextButton.Active = true

                    return
                end

                local v503 = Information:FindFirstChild("DisableChairs")

                if not v503 then
                    v503 = Instance.new("BoolValue")
                    v503.Name = "DisableChairs"
                    v503.Value = false
                    v503.Parent = Information
                end

                v503.Value = not v503.Value
                MainGameEvent:FireServer("ChangeSettings", "DisableChairs", v503.Value)

                local function disableAllSeats(arg76) -- line: 2334
                    for _, descendant_1 in ipairs(workspace:GetDescendants()) do
                        if descendant_1:IsA("Seat") or descendant_1:IsA("VehicleSeat") then
                            if arg76 then
                                pcall(function() -- line: 2338
                                    -- upvalues:
                                    --  [1] descendant_1 (copy)

                                    descendant_1:Sit(nil)
                                end)
                                descendant_1.CanTouch = false
                            else
                                descendant_1.CanTouch = true
                            end
                        end
                    end
                end

                if v503.Value then
                    disableAllSeats(true)
                    TweenService:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.Switch,
                        TweenInfo.new(0.5),
                        { BackgroundColor3 = Color3.new(0, 1, 0) }
                    ):Play()
                    TweenService:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.Switch.UIStroke,
                        TweenInfo.new(0.5),
                        { Color = Color3.new(0, 1, 0.0313725) }
                    ):Play()
                    TweenService:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.Switch,
                        TweenInfo.new(0.5),
                        { Position = UDim2.new(0.5, 0, 0, 0) }
                    ):Play()
                else
                    for _, val_14 in ipairs(workspace:GetDescendants()) do
                        if val_14:IsA("Seat") or val_14:IsA("VehicleSeat") then
                            val_14.CanTouch = true
                        end
                    end

                    TweenService:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.Switch,
                        TweenInfo.new(0.5),
                        { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
                    ):Play()
                    TweenService:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.Switch.UIStroke,
                        TweenInfo.new(0.5),
                        { Color = Color3.new(1, 0, 0.0156863) }
                    ):Play()
                    TweenService:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.Switch,
                        TweenInfo.new(0.5),
                        { Position = UDim2.new(0, 0, 0, 0) }
                    ):Play()
                end

                TextButton.Active = true
            end
        )
        task.spawn(function() -- line: 2374
            -- upvalues:
            --  [1] LocalPlayer_2 (copy)
            --  [2] TweenService (copy)
            --  [3] MainScreenGui (copy)

            local DisableChairs = LocalPlayer_2:WaitForChild("DataFolder"):WaitForChild(
                "Information"
            ):WaitForChild("DisableChairs")
            task.wait(1)

            if DisableChairs.Value then
                for _, val_15 in ipairs(workspace:GetDescendants()) do
                    if val_15:IsA("Seat") or val_15:IsA("VehicleSeat") then
                        pcall(function() -- line: 2383
                            -- upvalues:
                            --  [1] val_15 (copy)

                            val_15:Sit(nil)
                        end)
                        val_15.CanTouch = false
                    end
                end

                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { BackgroundColor3 = Color3.new(0, 1, 0) }
                ):Play()
                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.Switch.UIStroke,
                    TweenInfo.new(0.5),
                    { Color = Color3.new(0, 1, 0.0313725) }
                ):Play()
                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { Position = UDim2.new(0.5, 0, 0, 0) }
                ):Play()
            end
        end)
        game.ReplicatedStorage.Remotes.FovRemote.OnClientEvent:Connect(function(arguments_2) -- line: 2399
            -- upvalues:
            --  [1] TweenService (copy)
            --  [2] CurrentCamera (copy)

            if type(arguments_2) == "number" then
                TweenService:Create(
                    CurrentCamera,
                    TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                    { FieldOfView = arguments_2 }
                ):Play()
                _G.CameraFOV = arguments_2
            end
        end)
        local v518 = LocalPlayer_2.DataFolder.Information:FindFirstChild("Headless")
        local v519 = false

        if v518 ~= nil then
            v519 = if v518.Value ~= true then false else true
        end

        if v519 then
            v518 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch
            v518.BackgroundColor3 = Color3.new(0, 1, 0)
            v518.Position = UDim2.new(0.5, 0, 0, 0)
            v518.UIStroke.Color = Color3.new(0, 1, 0)
        end

        v518 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.TextButton.Activated
        v518:Connect(function() -- line: 2414
            -- upvalues:
            --  [1] v519 (ref)
            --  [2] MainGameEvent (copy)
            --  [3] TweenService (copy)
            --  [4] MainScreenGui (copy)

            v519 = not v519
            MainGameEvent:FireServer("ChangeSettings", "Headless", v519)

            if v519 then
                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { BackgroundColor3 = Color3.new(0, 1, 0) }
                ):Play()
                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch.UIStroke,
                    TweenInfo.new(0.5),
                    { Color = Color3.new(0, 1, 0.0313725) }
                ):Play()
                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { Position = UDim2.new(0.5, 0, 0, 0) }
                ):Play()
                _G.Notification("Headless is now applied! (requires reset.)")

                return
            end

            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
            ):Play()
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch.UIStroke,
                TweenInfo.new(0.5),
                { Color = Color3.new(1, 0, 0.0156863) }
            ):Play()
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { Position = UDim2.new(0, 0, 0, 0) }
            ):Play()
            _G.Notification("Headless is now disabled! (requires reset.)")
        end)
        local Korblox = LocalPlayer_2.DataFolder.Information:FindFirstChild("Korblox")
        v518 = false

        if Korblox ~= nil then
            v518 = Korblox.Value == true
        end

        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 2444
                -- upvalues:
                --  [1] v518 (ref)
                --  [2] MainGameEvent (copy)
                --  [3] TweenService (copy)
                --  [4] MainScreenGui (copy)

                v518 = not v518
                MainGameEvent:FireServer("ChangeSettings", "Korblox", v518)

                if v518 then
                    TweenService:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch,
                        TweenInfo.new(0.5),
                        { BackgroundColor3 = Color3.new(0, 1, 0) }
                    ):Play()
                    TweenService:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch.UIStroke,
                        TweenInfo.new(0.5),
                        { Color = Color3.new(0, 1, 0.0313725) }
                    ):Play()
                    TweenService:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch,
                        TweenInfo.new(0.5),
                        { Position = UDim2.new(0.5, 0, 0, 0) }
                    ):Play()
                    _G.Notification("Korblox is now applied!")

                    return
                end

                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
                ):Play()
                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch.UIStroke,
                    TweenInfo.new(0.5),
                    { Color = Color3.new(1, 0, 0.0156863) }
                ):Play()
                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { Position = UDim2.new(0, 0, 0, 0) }
                ):Play()
                _G.Notification("Korblox is now disabled!")
            end
        )
        local v532 = true
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 2474
                -- upvalues:
                --  [1] v532 (ref)
                --  [2] MainGameEvent (copy)
                --  [3] TweenService (copy)
                --  [4] MainScreenGui (copy)

                v532 = not v532
                MainGameEvent:FireServer("ChangeSettings", "SpawnTipJar", v532)

                if v532 then
                    TweenService:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch,
                        TweenInfo.new(0.5),
                        { BackgroundColor3 = Color3.new(0, 1, 0) }
                    ):Play()
                    TweenService:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch.UIStroke,
                        TweenInfo.new(0.5),
                        { Color = Color3.new(0, 1, 0.0313725) }
                    ):Play()
                    TweenService:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch,
                        TweenInfo.new(0.5),
                        { Position = UDim2.new(0.5, 0, 0, 0) }
                    ):Play()
                    _G.Notification("You will spawn with TipJar!")

                    return
                end

                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
                ):Play()
                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch.UIStroke,
                    TweenInfo.new(0.5),
                    { Color = Color3.new(1, 0, 0.0156863) }
                ):Play()
                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { Position = UDim2.new(0, 0, 0, 0) }
                ):Play()
                _G.Notification("You will no longer spawn with TipJar!")
            end
        )
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Loadout.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 2502
                -- upvalues:
                --  [1] MainScreenGui (copy)

                MainScreenGui.Crew.Loadout.Visible = true
                MainScreenGui.Crew.Settings.Visible = false
            end
        )
        local AutoReload = LocalPlayer_2.DataFolder.Information:WaitForChild("AutoReload")
        local Value_4 = AutoReload.Value

        if Value_4 then
            local Switch_18 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch
            local tweenInfo_42 = TweenInfo.new(0.5)
            TweenService:Create(
                Switch_18,
                tweenInfo_42,
                { BackgroundColor3 = Color3.new(0, 1, 0), Position = UDim2.new(0.5, 0, 0, 0) }
            ):Play()
            local UIStroke_10 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch.UIStroke
            local tweenInfo_43 = TweenInfo.new(0.5)
            TweenService:Create(UIStroke_10, tweenInfo_43, { Color = Color3.new(0, 1, 0.0313725) }):Play()
        else
            local Switch_19 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch
            local tweenInfo_44 = TweenInfo.new(0.5)
            TweenService:Create(
                Switch_19,
                tweenInfo_44,
                {
                    BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392),
                    Position = UDim2.new(0, 0, 0, 0)
                }
            ):Play()
            local UIStroke_11 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch.UIStroke
            local tweenInfo_45 = TweenInfo.new(0.5)
            TweenService:Create(UIStroke_11, tweenInfo_45, { Color = Color3.new(1, 0, 0.0156863) }):Play()
        end

        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 2528
                -- upvalues:
                --  [1] Value_4 (ref)
                --  [2] AutoReload (copy)
                --  [3] MainGameEvent (copy)
                --  [4] TweenService (copy)
                --  [5] MainScreenGui (copy)

                Value_4 = not Value_4
                AutoReload.Value = Value_4
                MainGameEvent:FireServer("ChangeSettings", "AutoReload", Value_4)

                if Value_4 then
                    TweenService:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch,
                        TweenInfo.new(0.5),
                        { BackgroundColor3 = Color3.new(0, 1, 0) }
                    ):Play()
                    TweenService:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch.UIStroke,
                        TweenInfo.new(0.5),
                        { Color = Color3.new(0, 1, 0.0313725) }
                    ):Play()
                    TweenService:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch,
                        TweenInfo.new(0.5),
                        { Position = UDim2.new(0.5, 0, 0, 0) }
                    ):Play()

                    return
                end

                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
                ):Play()
                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch.UIStroke,
                    TweenInfo.new(0.5),
                    { Color = Color3.new(1, 0, 0.0156863) }
                ):Play()
                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { Position = UDim2.new(0, 0, 0, 0) }
                ):Play()
            end
        )
        local v545 = 0
        RunService.RenderStepped:Connect(function() -- line: 2559
            -- upvalues:
            --  [1] Value_4 (ref)
            --  [2] LocalPlayer_2 (copy)
            --  [3] v545 (ref)
            --  [4] MainGameEvent (copy)

            if not Value_4 then
                return
            end

            local Character_1 = LocalPlayer_2.Character

            if not Character_1 then
                return
            end

            local Tool = Character_1:FindFirstChildWhichIsA("Tool")

            if not Tool then
                return
            end

            local Ammo = Tool:FindFirstChild("Ammo")
            local MaxAmmo = Tool:FindFirstChild("MaxAmmo")

            if Ammo and MaxAmmo and Ammo.Value == 0 and Ammo.Value < MaxAmmo.Value then
                local clockTime = os.clock()

                if clockTime - v545 >= 0.5 then
                    v545 = clockTime
                    MainGameEvent:FireServer("Reload", true)
                end
            end
        end)

        for _, child_10 in pairs(
            MainScreenGui.WeaponSkinsGUI.Body.Wrapper.SkinView.Frame.Skins.Contents.ShopEntry:GetChildren()
        ) do
            if child_10:IsA("Frame") and child_10:GetAttribute("SkinPack") then
                local v547 = nil
                local v548 = false
                child_10.info.InputBegan:Connect(function() -- line: 2588
                    -- upvalues:
                    --  [1] v547 (ref)
                    --  [2] child_10 (copy)
                    --  [3] MainScreenGui (copy)
                    --  [4] TweenService (copy)

                    if not v547 then
                        v547 = Instance.new("TextLabel")
                        v547.Size = UDim2.new(0, 0, 0, 40)
                        v547.BackgroundTransparency = 0
                        v547.ClipsDescendants = true
                        v547.BackgroundColor3 = Color3.new(1, 1, 1)
                        v547.AnchorPoint = Vector2.new(0.5, 0.5)
                        v547.Position = UDim2.new(
                            0,
                            child_10.info.AbsolutePosition.X,
                            0,
                            child_10.info.AbsolutePosition.Y
                        )
                        v547.Font = Enum.Font.GothamBold
                        v547.TextColor3 = Color3.new(1, 1, 1)
                        v547.TextStrokeTransparency = 0
                        v547.TextSize = 15
                        v547.TextStrokeColor3 = Color3.new(0, 0, 0)
                        v547.Text = child_10.info.NewTextValue.Value
                        local UICorner = Instance.new("UICorner")
                        UICorner.CornerRadius = UDim.new(0.1, 0)
                        UICorner.Parent = v547
                        v547.Parent = MainScreenGui
                        TweenService:Create(
                            v547,
                            TweenInfo.new(0.5),
                            { Size = UDim2.new(0, v547.TextBounds.X + 25, 0, 40) }
                        ):Play()
                    end
                end)
                child_10.info.InputEnded:Connect(function() -- line: 2613
                    -- upvalues:
                    --  [1] v548 (ref)
                    --  [2] v547 (ref)
                    --  [3] TweenService (copy)

                    if not v548 and v547 then
                        v548 = true
                        TweenService:Create(
                            v547,
                            TweenInfo.new(0.5),
                            { Size = UDim2.new(0, 0, 0, 40) }
                        ):Play()
                        task.wait(0.5)
                        v547:Destroy()
                        v548 = false
                        v547 = nil
                    end
                end)
            end
        end

        for _, child_11 in pairs(MainScreenGui.Crew.BottomLeft.Frame:GetChildren()) do
            if child_11.Name ~= child_11:IsA("ImageButton") and not child_11:IsA("UIListLayout") then
                child_11.ImageTransparency = 1
                local ImageLabel_1 = Instance.new("ImageLabel")
                ImageLabel_1.BackgroundTransparency = 1
                ImageLabel_1.Image = child_11.Image
                ImageLabel_1.Size = UDim2.new(1, 0, 1, 0)
                ImageLabel_1.Parent = child_11
                local v561 = false
                child_11.MouseEnter:Connect(function() -- line: 2635
                    -- upvalues:
                    --  [1] v561 (ref)
                    --  [2] TweenService (copy)
                    --  [3] ImageLabel_1 (copy)

                    if not v561 then
                        v561 = true
                        TweenService:Create(
                            ImageLabel_1,
                            TweenInfo.new(0.25),
                            { Position = UDim2.new(0, 0, -0.25, 0) }
                        ):Play()
                    end
                end)
                child_11.MouseLeave:Connect(function() -- line: 2643
                    -- upvalues:
                    --  [1] v561 (ref)
                    --  [2] TweenService (copy)
                    --  [3] ImageLabel_1 (copy)

                    if v561 then
                        v561 = false
                        TweenService:Create(
                            ImageLabel_1,
                            TweenInfo.new(0.25),
                            { Position = UDim2.new(0, 0, 0, 0) }
                        ):Play()
                    end
                end)
            end
        end

        function findImageDecal(arg78) -- line: 2655
            -- upvalues:
            --  [1] MarketplaceService (copy)
            --  [2] MainScreenGui (copy)

            local v566 = nil
            local v567 = arg78
            pcall(function() -- line: 2658
                -- upvalues:
                --  [1] v566 (ref)
                --  [2] MarketplaceService (ref)
                --  [3] v567 (ref)

                v566 = MarketplaceService:GetProductInfo(v567)
            end)

            if not v566 then
                return false
            end

            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.Image = "rbxassetid://6646175684"
            local v569 = v566
            local v571

            while true do
                if not (arg78 - v567 < 300) then
                    break
                end

                v571 = nil
                pcall(function() -- line: 2668
                    -- upvalues:
                    --  [1] v571 (ref)
                    --  [2] MarketplaceService (ref)
                    --  [3] v567 (ref)

                    v571 = MarketplaceService:GetProductInfo(v567)
                end)

                if v571 and v571.AssetTypeId == 1 and v569.Creator.Id == v571.Creator.Id then
                    return v567
                end

                v567 -= 1

                if (arg78 - v567) % 25 == 0 then
                    task.wait()
                end

                if (arg78 - v567) % 2 == 0 then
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

        chosenCursorId = nil
        local v573 = nil

        function CursorImageCheck() -- line: 2692
            -- upvalues:
            --  [1] v573 (ref)

            return (tonumber(v573))
        end

        local v574 = false

        local function UpdateCursorIcon(arg79) -- line: 2696
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] v573 (ref)

            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.BackgroundColor3 = Color3.fromRGB(
                70,
                70,
                70
            )

            if not arg79 or not tonumber(arg79) then
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.Text = "Enter A Valid Image ID"
                chosenCursorId = nil
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.Image = "rbxassetid://6312476440"

                return
            end

            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.Text = arg79
            chosenCursorId = arg79
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.Image = "rbxassetid://" .. arg79
            MainScreenGui.Aim.CursorImage.Image = "rbxassetid://" .. v573
        end

        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.FocusLost:connect(function() -- line: 2709
            -- upvalues:
            --  [1] v574 (ref)
            --  [2] MainScreenGui (copy)
            --  [3] UpdateCursorIcon (copy)

            if v574 == false then
                v574 = true
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.Active = false
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.TextEditable = false
                local Text_1 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.Text
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.Text = "Searching: " .. Text_1

                if tonumber(Text_1) then
                    UpdateCursorIcon((findImageDecal((tonumber(Text_1)))))
                else
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.BackgroundColor3 = Color3.fromRGB(
                        70,
                        70,
                        70
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.Text = "Enter A Valid Image ID"
                    chosenCursorId = nil
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.Image = "rbxassetid://6312476440"
                end

                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.Active = true
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.TextEditable = true
                v574 = false
            end
        end)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.TextButton.Activated:connect(
            function() -- line: 2726
                -- upvalues:
                --  [1] v574 (ref)
                --  [2] MainGameEvent (copy)

                if v574 == false then
                    v574 = true
                    MainGameEvent:FireServer("UpdateCursorImage", chosenCursorId)
                    v574 = false
                end
            end
        )
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Reset.Activated:connect(function() -- line: 2733
            -- upvalues:
            --  [1] v574 (ref)
            --  [2] MainGameEvent (copy)

            if v574 == false then
                v574 = true
                MainGameEvent:FireServer("ResetCursorImage", chosenCursorId)
                v574 = false
            end
        end)
        task.spawn(function() -- line: 2740
            -- upvalues:
            --  [1] LocalPlayer (copy)
            --  [2] v573 (ref)
            --  [3] UpdateCursorIcon (copy)

            LocalPlayer.DataFolder:WaitForChild("CursorImage")
            v573 = LocalPlayer.DataFolder.CursorImage.Value
            UpdateCursorIcon(LocalPlayer.DataFolder.CursorImage.Value)
            LocalPlayer.DataFolder.CursorImage.Changed:connect(function() -- line: 2744
                -- upvalues:
                --  [1] v573 (ref)
                --  [2] LocalPlayer (ref)
                --  [3] UpdateCursorIcon (ref)

                v573 = LocalPlayer.DataFolder.CursorImage.Value
                UpdateCursorIcon(LocalPlayer.DataFolder.CursorImage.Value)
            end)
        end)
        local t_87 = {
            {
                name = "Default",
                imageId = "rbxasset://textures/MouseLockedCursor.png",
                numericId = nil
            },
            { name = "Crosshair 1", imageId = "rbxassetid://6858009011", numericId = 6646175684 },
            { name = "Crosshair 2", imageId = "rbxassetid://41774151", numericId = 6312476440 },
            { name = "Crosshair 3", imageId = "rbxassetid://11719595104", numericId = 5141989988 },
            { name = "Crosshair 4", imageId = "rbxassetid://11984821416", numericId = 5141990145 },
            { name = "Crosshair 5", imageId = "rbxassetid://12556702900", numericId = 5141990340 },
            { name = "Crosshair 6", imageId = "rbxassetid://10942997895", numericId = 5141990544 },
            { name = "Crosshair 7", imageId = "rbxassetid://10811362441", numericId = 5141990746 },
            {
                name = "Crosshair 8",
                imageId = "rbxassetid://12825309119",
                numericId = 88782089670375
            },
            { name = "Crosshair 9", imageId = "rbxassetid://13837548184", numericId = 5141991192 },
            { name = "Crosshair 10", imageId = "rbxassetid://4048495248", numericId = 5141991410 },
            { name = "Crosshair 11", imageId = "rbxassetid://10891594349", numericId = 5141991620 },
            { name = "Crosshair 12", imageId = "rbxassetid://11725874103", numericId = 5141991836 },
            { name = "Crosshair 13", imageId = "rbxassetid://5516824261", numericId = 5141992052 }
        }
        local Crosshairs = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshairs
        local v577 = Crosshairs:FindFirstChild("SwitchFrame")

        if v577 then
            v577 = Crosshairs.SwitchFrame:FindFirstChild("TextButton")
        end

        local CrosshairPicker = MainScreenGui.Crew:FindFirstChild("CrosshairPicker")

        if not v577 or not CrosshairPicker then
            return
        end

        local Template_4 = CrosshairPicker:FindFirstChild("Template")
        local v578 = false

        local function populatePicker() -- line: 2778
            -- upvalues:
            --  [1] v578 (ref)
            --  [2] t_87 (copy)
            --  [3] Template_4 (copy)
            --  [4] v573 (ref)
            --  [5] UpdateCursorIcon (copy)
            --  [6] MainScreenGui (copy)
            --  [7] MainGameEvent (copy)
            --  [8] CrosshairPicker (copy)

            if v578 then
                return
            end

            v578 = true

            for key_29, val_16 in ipairs(t_87) do
                local v579 = Template_4:Clone()
                v579.Name = "Entry" .. tostring(key_29)
                v579.Visible = true
                v579.LayoutOrder = key_29
                local Preview = v579:FindFirstChild("Preview")

                if Preview then
                    Preview.Image = val_16.imageId
                end

                local IDLabel = v579:FindFirstChild("IDLabel")

                if IDLabel then
                    if val_16.numericId then
                        IDLabel.Text = val_16.name .. " (ID: " .. tostring(val_16.numericId) .. ")"
                    else
                        IDLabel.Text = val_16.name
                    end
                end

                local EquipButton = v579:FindFirstChild("EquipButton")

                if EquipButton then
                    EquipButton.MouseButton1Click:Connect(function() -- line: 2804
                        -- upvalues:
                        --  [1] val_16 (copy)
                        --  [2] v573 (ref)
                        --  [3] UpdateCursorIcon (ref)
                        --  [4] MainScreenGui (ref)
                        --  [5] MainGameEvent (ref)

                        if val_16.numericId then
                            local v580 = val_16.imageId:match("rbxassetid://(%d+)")
                            chosenCursorId = v580 or tostring(val_16.numericId)
                            v573 = v580 or tostring(val_16.numericId)
                            UpdateCursorIcon(chosenCursorId)
                            MainScreenGui.Aim.CursorImage.Image = val_16.imageId
                            MainGameEvent:FireServer("UpdateCursorImage", chosenCursorId)
                        else
                            chosenCursorId = nil
                            v573 = nil
                            MainScreenGui.Aim.CursorImage.Image = ""
                            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.Image = "rbxassetid://6312476440"
                            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.Text = "Enter A Valid Image ID"
                            MainGameEvent:FireServer("ResetCursorImage", nil)
                        end

                        if _G.Notification then
                            _G.Notification("Crosshair equipped: " .. val_16.name)
                        end
                    end)
                end

                v579.Parent = CrosshairPicker
            end
        end

        v577.Activated:Connect(function() -- line: 2830
            -- upvalues:
            --  [1] CrosshairPicker (copy)
            --  [2] populatePicker (copy)
            --  [3] MainScreenGui (copy)

            if not CrosshairPicker.Visible then
                populatePicker()
                local Settings = MainScreenGui.Crew:FindFirstChild("Settings")

                if Settings then
                    CrosshairPicker.Position = UDim2.new(
                        Settings.Position.X.Scale + Settings.Size.X.Scale / 2 + 0.01,
                        0,
                        0.5,
                        0
                    )
                end

                CrosshairPicker.Visible = true

                return
            end

            CrosshairPicker.Visible = false
        end)

        local function v587(arg80) -- line: 2844
            -- upvalues:
            --  [1] MainGameEvent (copy)

            wait(0.5)

            if
                arg80.Name ~= "ProximityPrompts"
                and arg80.Name ~= "ContextActionGui"
                and arg80.Name ~= "ControlGui"
                and arg80.Name ~= "GoThruGui"
            then
                local v583 = " / extra information: "
                local v584 = 0

                local function collectGuiText(arg81) -- line: 2849
                    -- upvalues:
                    --  [1] v583 (ref)
                    --  [2] v584 (ref)
                    --  [3] collectGuiText (copy)

                    if arg81:IsA("TextLabel") or arg81:isA("TextBox") or arg81:IsA("TextButton") then
                        v583 ..= " / " .. arg81.Text
                        v584 += 1
                    end

                    for _, child_12 in pairs(arg81:GetChildren()) do
                        collectGuiText(child_12)
                    end
                end

                collectGuiText(arg80)

                if v584 > 0 then
                    MainGameEvent:FireServer("GUI_CHECK", arg80, arg80.Name .. v583)
                end
            end
        end

        LocalPlayer.PlayerGui.ChildAdded:connect(v587)
        local v588 = _G.LowGFXCache
        local v589 = _G

        if not v588 then
            v588 = {}
        end

        v589.LowGFXCache = v588
        local v590 = false

        local function applyLowGFX(arg82) -- line: 2871
            if _G.ShadersEnabled then
                return
            end

            if arg82:IsA("BasePart") and arg82.Material ~= Enum.Material.Snow then
                if not _G.LowGFXCache[arg82] then
                    _G.LowGFXCache[arg82] = arg82.Material
                end

                arg82.Material = Enum.Material.SmoothPlastic
            end
        end

        local function revertLowGFX() -- line: 2882
            for key_31, val_17 in pairs(_G.LowGFXCache) do
                if key_31 and key_31:IsDescendantOf(workspace) then
                    key_31.Material = val_17
                end
            end

            _G.LowGFXCache = {}
        end

        local _ = function() --[[ applyToAllLoadedParts ]] -- line: 2891
            -- upvalues:
            --  [1] applyLowGFX (copy)

            if _G.ShadersEnabled then
                return
            end

            for _, val_18 in ipairs(workspace:GetDescendants()) do
                applyLowGFX(val_18)
            end
        end

        local _ = function(arg83) --[[ handleSnowEffect ]] -- line: 2899
            local SnowBlock = _G.SnowBlock

            if _G.Snowing and SnowBlock then
                if arg83 then
                    SnowBlock.Parent = nil

                    return
                end

                SnowBlock.Parent = workspace.Ignored
            end
        end

        local TextButton_1 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.TextButton
        local Switch_24 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch
        workspace.DescendantAdded:Connect(function(descendant_5: Instance) -- line: 2910
            -- upvalues:
            --  [1] applyLowGFX (copy)

            if _G.Reduce_Lag and not _G.ShadersEnabled then
                applyLowGFX(descendant_5)
            end
        end)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.CustomSky.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 2915
                -- upvalues:
                --  [1] MainScreenGui (copy)

                MainScreenGui.Crew.CustomSky.Visible = true
                MainScreenGui.Crew.Settings.Visible = false
            end
        )
        TextButton_1.MouseButton1Click:Connect(function() -- line: 2920
            -- upvalues:
            --  [1] v590 (ref)
            --  [2] MainGameEvent (copy)
            --  [3] applyLowGFX (copy)
            --  [4] Switch_24 (copy)
            --  [5] revertLowGFX (copy)

            if v590 then
                return
            end

            v590 = true

            if _G.ShadersEnabled then
                _G.Notification("Disable Shaders First")
                v590 = false

                return
            end

            _G.Reduce_Lag = not _G.Reduce_Lag
            MainGameEvent:FireServer("ChangeSettings", "LowGFX", _G.Reduce_Lag)

            if _G.Reduce_Lag then
                local SnowBlock_1 = _G.SnowBlock

                if _G.Snowing and SnowBlock_1 then
                    SnowBlock_1.Parent = nil
                end

                if not _G.ShadersEnabled then
                    for _, val_19 in ipairs(workspace:GetDescendants()) do
                        applyLowGFX(val_19)
                    end
                end

                Switch_24.BackgroundColor3 = Color3.new(0, 1, 0)
                Switch_24.Position = UDim2.new(0.5, 0, 0, 0)
                Switch_24.UIStroke.Color = Color3.new(0, 1, 0)
            else
                local SnowBlock_2 = _G.SnowBlock

                if _G.Snowing and SnowBlock_2 then
                    SnowBlock_2.Parent = workspace.Ignored
                end

                revertLowGFX()
                Switch_24.BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392)
                Switch_24.Position = UDim2.new(0, 0, 0, 0)
                Switch_24.UIStroke.Color = Color3.new(1, 0, 0.0156863)
            end

            task.spawn(function() -- line: 2949
                -- upvalues:
                --  [1] v590 (ref)

                task.wait(0.2)
                v590 = false
            end)
        end)

        local function HitmarkerState(arg85) -- line: 2955
            -- upvalues:
            --  [1] MainScreenGui (copy)

            if MainScreenGui.Aim.HitMarker then
                MainScreenGui.Aim.HitMarker.Visible = arg85
            end

            if MainScreenGui.Crew.Settings.Frame.InnerFrame.List.HitMarker.On then
                if arg85 then
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.HitMarker.On.TextColor3 = Color3.new(
                        0,
                        1,
                        0
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.HitMarker.On.Text = "On"
                else
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.HitMarker.On.TextColor3 = Color3.new(
                        1,
                        1,
                        1
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.HitMarker.On.Text = "On"
                end
            end

            if MainScreenGui.Crew.Settings.Frame.InnerFrame.List.HitMarker.Off then
                if not arg85 then
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.HitMarker.Off.TextColor3 = Color3.new(
                        1,
                        0,
                        0
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.HitMarker.Off.Text = "Off"

                    return
                end

                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.HitMarker.Off.TextColor3 = Color3.new(
                    1,
                    1,
                    1
                )
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.HitMarker.Off.Text = "Off"
            end
        end

        if game.ReplicatedStorage.ClientSettings.VIEWHIT.Value == nil then
            game.ReplicatedStorage.ClientSettings.VIEWHIT.Value = false
        end

        HitmarkerState(game.ReplicatedStorage.ClientSettings.VIEWHIT.Value)
        local Value_5 = game.ReplicatedStorage.ClientSettings.VIEWHIT.Value
        task.spawn(function() -- line: 2988
            -- upvalues:
            --  [1] HitmarkerState (copy)
            --  [2] Value_5 (ref)

            local v597 = require(game.ReplicatedStorage:WaitForChild("ClientSettingsStore")).Get(
                "HitMarker",
                nil
            )

            if type(v597) == "boolean" then
                game.ReplicatedStorage.ClientSettings.VIEWHIT.Value = v597
                HitmarkerState(v597)
                Value_5 = v597
            end
        end)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.HitMarker.On.MouseButton1Click:Connect(
            function() -- line: 2997
                -- upvalues:
                --  [1] Value_5 (ref)
                --  [2] HitmarkerState (copy)

                if Value_5 == false then
                    game.ReplicatedStorage.ClientSettings.VIEWHIT.Value = true
                    HitmarkerState(true)
                    Value_5 = true
                    require(game.ReplicatedStorage:WaitForChild("ClientSettingsStore")).Set(
                        "HitMarker",
                        true
                    )

                    if _G.Notification then
                        _G.Notification("Hitmarker is now enabled.")
                    end
                end
            end
        )
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.HitMarker.Off.MouseButton1Click:Connect(
            function() -- line: 3009
                -- upvalues:
                --  [1] Value_5 (ref)
                --  [2] HitmarkerState (copy)

                if Value_5 == true then
                    game.ReplicatedStorage.ClientSettings.VIEWHIT.Value = false
                    HitmarkerState(false)
                    Value_5 = false
                    require(game.ReplicatedStorage:WaitForChild("ClientSettingsStore")).Set(
                        "HitMarker",
                        false
                    )

                    if _G.Notification then
                        _G.Notification("Hitmarker is now disabled.")
                    end
                end
            end
        )
        local Sprint = LocalPlayer_2.DataFolder.Information:FindFirstChild("Sprint")
        local v598 = false

        if Sprint ~= nil then
            v598 = Sprint.Value == true
        end

        local Crew_2 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Sprint.SwitchFrame.TextButton.Activated
        local v599 = false
        Crew_2:Connect(function() -- line: 3024
            -- upvalues:
            --  [1] v599 (ref)
            --  [2] v598 (ref)
            --  [3] MainGameEvent (copy)
            --  [4] MainScreenGui (copy)
            --  [5] TweenService (copy)

            if v599 then
                return
            end

            v599 = true
            v598 = not v598
            MainGameEvent:FireServer("ChangeSettings", "Sprint", v598)
            local _ = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Sprint.SwitchFrame.Switch

            if v598 then
                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Sprint.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { BackgroundColor3 = Color3.new(0, 1, 0) }
                ):Play()
                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Sprint.SwitchFrame.Switch.UIStroke,
                    TweenInfo.new(0.5),
                    { Color = Color3.new(0, 1, 0.0313725) }
                ):Play()
                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Sprint.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { Position = UDim2.new(0.5, 0, 0, 0) }
                ):Play()
            else
                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Sprint.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
                ):Play()
                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Sprint.SwitchFrame.Switch.UIStroke,
                    TweenInfo.new(0.5),
                    { Color = Color3.new(1, 0, 0.0156863) }
                ):Play()
                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Sprint.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { Position = UDim2.new(0, 0, 0, 0) }
                ):Play()
            end

            task.wait(0.2)
            v599 = false
        end)

        if LocalPlayer.DataFolder.Information.Sprint.Value == true then
            local Switch_30 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Sprint.SwitchFrame.Switch
            local tweenInfo_62 = TweenInfo.new(0.5)
            TweenService:Create(Switch_30, tweenInfo_62, { BackgroundColor3 = Color3.new(0, 1, 0) }):Play()
            local New_54 = TweenInfo.new
            local UIStroke_18 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Sprint.SwitchFrame.Switch.UIStroke
            New_54 = New_54(0.5)
            TweenService:Create(UIStroke_18, New_54, { Color = Color3.new(0, 1, 0.0313725) }):Play()
            local New_55 = TweenInfo.new
            local Switch_31 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Sprint.SwitchFrame.Switch
            New_55 = New_55(0.5)
            TweenService:Create(Switch_31, New_55, { Position = UDim2.new(0.5, 0, 0, 0) }):Play()
        else
            local New_56 = TweenInfo.new
            local Switch_32 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Sprint.SwitchFrame.Switch
            New_56 = New_56(0.5)
            TweenService:Create(
                Switch_32,
                New_56,
                { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
            ):Play()
            local New_57 = TweenInfo.new
            local UIStroke_19 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Sprint.SwitchFrame.Switch.UIStroke
            New_57 = New_57(0.5)
            TweenService:Create(UIStroke_19, New_57, { Color = Color3.new(1, 0, 0.0156863) }):Play()
            local New_58 = TweenInfo.new
            local Switch_33 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Sprint.SwitchFrame.Switch
            New_58 = New_58(0.5)
            TweenService:Create(Switch_33, New_58, { Position = UDim2.new(0, 0, 0, 0) }):Play()
        end

        local v612 = false
        local v613 = false
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ShowTags.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 3083
                -- upvalues:
                --  [1] v612 (ref)
                --  [2] v613 (ref)
                --  [3] MainGameEvent (copy)
                --  [4] MainScreenGui (copy)
                --  [5] TweenService (copy)

                if v612 then
                    return
                end

                v612 = true
                v613 = not v613
                MainGameEvent:FireServer("ChangeSettings", "ShowTags", v613)
                local Switch_34 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ShowTags.SwitchFrame.Switch
                local Label = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ShowTags.Label

                if v613 then
                    TweenService:Create(
                        Switch_34,
                        TweenInfo.new(0.5),
                        { BackgroundColor3 = Color3.new(0, 1, 0) }
                    ):Play()
                    TweenService:Create(
                        Switch_34.UIStroke,
                        TweenInfo.new(0.5),
                        { Color = Color3.new(0, 1, 0.0313725) }
                    ):Play()
                    TweenService:Create(
                        Switch_34,
                        TweenInfo.new(0.5),
                        { Position = UDim2.new(0.5, 0, 0, 0) }
                    ):Play()
                    Label.Text = "Hide Tags"
                else
                    TweenService:Create(
                        Switch_34,
                        TweenInfo.new(0.5),
                        { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
                    ):Play()
                    TweenService:Create(
                        Switch_34.UIStroke,
                        TweenInfo.new(0.5),
                        { Color = Color3.new(1, 0, 0.0156863) }
                    ):Play()
                    TweenService:Create(
                        Switch_34,
                        TweenInfo.new(0.5),
                        { Position = UDim2.new(0, 0, 0, 0) }
                    ):Play()
                    Label.Text = "Show Tags"
                end

                task.wait(0.2)
                v612 = false
            end
        )
        local ShowTags = LocalPlayer.DataFolder.Information:FindFirstChild("ShowTags")
        local AntiFling, Atmosphere, BloomEffect, ColorCorrectionEffect, Crew_10, Crew_11, Crew_12, Crew_13, Crew_14, Crew_15, Crew_16, Crew_17, Crew_18, Crew_19, Crew_20, Crew_21, Crew_22, Crew_23, Crew_24, Crew_7, Crew_8, Crew_9, DataFolder_2, DataFolder_3, New_59, OnClientEvent, OnClientEvent_1, Promotion, ScrollingFrame_5, ShaderApplyIDK, SpawnTipJar, SpawnWithTipJar, SpawnWithTipJar_1, SpawnWithTipJar_2, SpawnWithTipJar_3, SpawnWithTipJar_4, SpawnWithTipJar_5, Time_1, Value_9, WeaponSkinsGUI, bindSkinTooltip, t_109, t_110, t_111, t_115
        local v640, v644, v645, v647, v650, v664, v680, v681, v696, v698, v699, v700, v701, v708, v730, v743

        if ShowTags then
            local v621, v622

            if ShowTags.Value == true then
                v613 = true
                local Crew_3 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ShowTags.Label
                Crew_3.Text = "Hide Tags"
                local Crew_4 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ShowTags.SwitchFrame.Switch
                local tweenInfo_69 = TweenInfo.new(0.5)
                TweenService:Create(
                    Crew_4,
                    tweenInfo_69,
                    { BackgroundColor3 = Color3.new(0, 1, 0) }
                ):Play()
                local Crew_5 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ShowTags.SwitchFrame.Switch.UIStroke
                local tweenInfo_70 = TweenInfo.new(0.5)
                TweenService:Create(Crew_5, tweenInfo_70, { Color = Color3.new(0, 1, 0.0313725) }):Play()
                local Crew_6 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ShowTags.SwitchFrame.Switch
                local tweenInfo_71 = TweenInfo.new(0.5)
                local t_108 = { Position = nil }
                v621 = 0.5
                v622 = 0
                t_108.Position = UDim2.new(v621, v622, 0, 0)
                TweenService:Create(Crew_6, tweenInfo_71, t_108):Play()
            else
                v613 = false
                Crew_7 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ShowTags.Label
                Crew_7.Text = "Show Tags"
                Crew_8 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ShowTags.SwitchFrame.Switch
                local tweenInfo_72 = TweenInfo.new(0.5)
                t_109 = { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
                TweenService:Create(Crew_8, tweenInfo_72, t_109):Play()
                Crew_9 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ShowTags.SwitchFrame.Switch.UIStroke
                local tweenInfo_73 = TweenInfo.new(0.5)
                t_110 = { Color = Color3.new(1, 0, 0.0156863) }
                TweenService:Create(Crew_9, tweenInfo_73, t_110):Play()
                Crew_10 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ShowTags.SwitchFrame.Switch
                local tweenInfo_74 = TweenInfo.new(0.5)
                t_111 = { Position = nil }
                v621 = 0
                v622 = 0
                t_111.Position = UDim2.new(v621, v622, 0, 0)
                TweenService:Create(Crew_10, tweenInfo_74, t_111):Play()
            end

            AntiFling = LocalPlayer_2.DataFolder.Information:FindFirstChild("AntiFling")

            if AntiFling then
                if AntiFling.Value == true then
                    Crew_11 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.Switch
                    Crew_11.BackgroundColor3 = Color3.new(0, 1, 0)
                    Crew_11.Position = UDim2.new(0.5, 0, 0, 0)
                    New_59 = Color3.new
                    local UIStroke_22 = Crew_11.UIStroke
                    New_59 = New_59(0, 1, 0)
                    UIStroke_22.Color = New_59

                    function v640() -- line: 3156
                        -- upvalues:
                        --  [1] LocalPlayer_2 (copy)

                        local Humanoid_8 = (LocalPlayer_2.Character or LocalPlayer_2.CharacterAdded:Wait()):WaitForChild(
                            "Humanoid",
                            10
                        )

                        if Humanoid_8 then
                            Humanoid_8:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
                            Humanoid_8:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
                            Humanoid_8:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false)
                        end
                    end

                    task.spawn(v640)
                end
            end

            Crew_12 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.TextButton.Activated

            function v644() -- line: 3168
                -- upvalues:
                --  [1] MainScreenGui (copy)
                --  [2] MainGameEvent (copy)

                local TextButton_2 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.TextButton
                TextButton_2.Active = false
                local LocalPlayer_3 = game.Players.LocalPlayer
                local v641 = LocalPlayer_3:FindFirstChild("DataFolder")

                if not v641 then
                    warn(">> Datafolder not found for player.")
                    TextButton_2.Active = true

                    return
                end

                local v642 = v641:FindFirstChild("Information")

                if not v642 then
                    warn(">> Data information not found for player.")
                    TextButton_2.Active = true

                    return
                end

                v641 = v642:FindFirstChild("AntiFling")

                if not v641 then
                    v641 = Instance.new("BoolValue")
                    v641.Name = "AntiFling"
                    v641.Value = false
                    v641.Parent = v642
                end

                v641.Value = not v641.Value
                MainGameEvent:FireServer("ChangeSettings", "AntiFling", v641.Value)
                local v643

                if v641.Value then
                    v642 = LocalPlayer_3.Character or LocalPlayer_3.CharacterAdded:Wait()
                    v643 = v642:WaitForChild("Humanoid")
                    v643:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
                    v643:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
                    v643:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false)
                    task.delay(0.01, function() -- line: 3205
                        -- upvalues:
                        --  [1] TextButton_2 (copy)
                        --  [2] MainScreenGui (ref)

                        TextButton_2.Active = true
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
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.Switch.UIStroke.Color = Color3.new(
                            0,
                            1,
                            0
                        )
                    end)

                    return
                end

                v643 = LocalPlayer_3.Character or LocalPlayer_3.CharacterAdded:Wait()
                local Humanoid_9 = v643:WaitForChild("Humanoid")
                Humanoid_9:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
                Humanoid_9:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
                Humanoid_9:SetStateEnabled(Enum.HumanoidStateType.GettingUp, true)
                task.delay(1, function() -- line: 3218
                    -- upvalues:
                    --  [1] TextButton_2 (copy)
                    --  [2] MainScreenGui (ref)

                    TextButton_2.Active = true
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
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.Switch.UIStroke.Color = Color3.new(
                        1,
                        0,
                        0.0156863
                    )
                end)
            end

            Crew_12:Connect(v644)
            Crew_13 = MainScreenGui.Crew.BottomLeft.Frame.Settings.Activated

            function v645() -- line: 3227
                -- upvalues:
                --  [1] MainScreenGui (copy)

                MainScreenGui.Crew.Settings.Visible = not MainScreenGui.Crew.Settings.Visible
            end

            Crew_13:connect(v645)

            function _G.Notification(arg86) -- line: 3230
                -- upvalues:
                --  [1] MainScreenGui (copy)
                --  [2] TweenService (copy)

                task.spawn(function() -- line: 3231
                    -- upvalues:
                    --  [1] arg86 (copy)
                    --  [2] MainScreenGui (ref)
                    --  [3] TweenService (ref)

                    local TextLabel_8 = Instance.new("TextLabel")
                    TextLabel_8.Size = UDim2.new(1, 0, 1, 0)
                    TextLabel_8.BackgroundColor3 = Color3.new(0.192157, 0.192157, 0.192157)
                    TextLabel_8.BackgroundTransparency = 0
                    TextLabel_8.Text = arg86
                    TextLabel_8.TextColor3 = Color3.new(0.956863, 0.956863, 0.956863)
                    TextLabel_8.TextStrokeTransparency = 0
                    TextLabel_8.TextStrokeColor3 = Color3.new(0.184314, 0.184314, 0.184314)
                    TextLabel_8.TextSize = 30
                    TextLabel_8.ZIndex = 10
                    TextLabel_8.Font = Enum.Font.Oswald
                    TextLabel_8.Parent = MainScreenGui.Notified
                    wait(1.6)
                    TweenService:Create(
                        TextLabel_8,
                        TweenInfo.new(2, Enum.EasingStyle.Linear),
                        { TextTransparency = 1, TextStrokeTransparency = 1 }
                    ):Play()
                    wait(2)
                    TextLabel_8:Destroy()
                end)
            end

            v647 = _G.Notification
            v647(
                "Welcome to /deshoodds " .. LocalPlayer_2.displayName .. "! Join Our Discord Server."
            )
            v650 = false

            function GiftPrompt(arg87, arg88, arg89) -- line: 3257
                -- upvalues:
                --  [1] v650 (ref)
                --  [2] MainScreenGui (copy)
                --  [3] LocalPlayer (copy)
                --  [4] MainGameEvent (copy)
                --  [5] Info_m (copy)

                if not v650 then
                    v650 = true
                    local GiftPrompt = MainScreenGui.GiftPrompt
                    local Commands = GiftPrompt.Commands.Title.TextLabel
                    local g_tostring = tostring(arg88)
                    Commands.Text = g_tostring
                    GiftPrompt.Visible = true
                    local v654 = {}
                    local New_60 = Instance.new("BindableEvent")

                    local function CreatePlayers(arg90) -- line: 3268
                        -- upvalues:
                        --  [1] GiftPrompt (copy)
                        --  [2] v654 (ref)
                        --  [3] LocalPlayer (ref)
                        --  [4] MainGameEvent (ref)
                        --  [5] Info_m (ref)
                        --  [6] arg87 (copy)
                        --  [7] arg89 (copy)
                        --  [8] New_60 (copy)

                        local v655 = GiftPrompt.Commands.PlayerList["Z:Player"]:Clone()
                        v655.Name = arg90.Name
                        v655.Visible = true
                        v655.Username.Text = arg90.Name
                        v655.Parent = GiftPrompt.Commands.PlayerList
                        table.insert(v654, arg90)

                        if arg90 ~= LocalPlayer then
                            v655.Buy.Text = "GIFT"
                            v655.Buy.BackgroundColor3 = Color3.new(0.133333, 0.72549, 1)
                        end

                        v655.Buy.MouseButton1Click:Connect(function() -- line: 3281
                            -- upvalues:
                            --  [1] MainGameEvent (ref)
                            --  [2] arg90 (copy)
                            --  [3] Info_m (ref)
                            --  [4] arg87 (ref)
                            --  [5] arg89 (ref)
                            --  [6] New_60 (ref)

                            MainGameEvent:FireServer(
                                "GamePurchase",
                                arg90.Name,
                                Info_m[arg87].GamepassIds[1],
                                Info_m[arg87].ProductId,
                                arg89,
                                arg87
                            )
                            New_60:Fire()
                        end)
                    end

                    for _, val_20 in pairs(game.Players:GetPlayers()) do
                        CreatePlayers(val_20)
                    end

                    local v657 = MainScreenGui.GiftPrompt.Close.Activated:connect(function() -- line: 3291
                        -- upvalues:
                        --  [1] New_60 (copy)

                        New_60:Fire()
                    end)
                    New_60.Event:Wait()
                    New_60:Destroy()
                    v657:Disconnect()

                    for _, val_21 in ipairs(GiftPrompt.Commands.PlayerList:GetChildren()) do
                        if val_21:IsA("Frame") and val_21.Name ~= "Z:Player" then
                            val_21:Destroy()
                        end
                    end

                    v654 = nil
                    MainScreenGui.GiftPrompt.Visible = false
                    v650 = false
                end
            end

            function bindSkinTooltip(arg91) -- line: 3311
                -- upvalues:
                --  [1] MainScreenGui (copy)
                --  [2] TweenService (copy)

                local v659 = nil
                local v660 = false
                arg91.InputBegan:Connect(function() -- line: 3314
                    -- upvalues:
                    --  [1] v659 (ref)
                    --  [2] v660 (ref)
                    --  [3] arg91 (copy)
                    --  [4] MainScreenGui (ref)
                    --  [5] TweenService (ref)

                    if v659 or v660 then
                        return
                    end

                    local TextLabel_9 = Instance.new("TextLabel")
                    TextLabel_9.Size = UDim2.new(0, 0, 0, 40)
                    TextLabel_9.BackgroundTransparency = 0
                    TextLabel_9.ClipsDescendants = true
                    TextLabel_9.BackgroundColor3 = Color3.new(1, 1, 1)
                    TextLabel_9.AnchorPoint = Vector2.new(0.5, 0.5)
                    TextLabel_9.Position = UDim2.new(
                        0,
                        arg91.AbsolutePosition.X,
                        0,
                        arg91.AbsolutePosition.Y
                    )
                    TextLabel_9.Font = Enum.Font.GothamBold
                    TextLabel_9.TextColor3 = Color3.new(1, 1, 1)
                    TextLabel_9.TextStrokeTransparency = 0
                    TextLabel_9.TextSize = 15
                    TextLabel_9.TextStrokeColor3 = Color3.new(0, 0, 0)
                    TextLabel_9.Text = arg91.NewTextValue.Value
                    local UICorner_1 = Instance.new("UICorner")
                    UICorner_1.CornerRadius = UDim.new(0.1, 0)
                    UICorner_1.Parent = TextLabel_9
                    TextLabel_9.Parent = MainScreenGui
                    v659 = TextLabel_9
                    TweenService:Create(
                        TextLabel_9,
                        TweenInfo.new(0.5),
                        { Size = UDim2.new(0, TextLabel_9.TextBounds.X + 25, 0, 40) }
                    ):Play()
                end)
                arg91.InputEnded:Connect(function() -- line: 3340
                    -- upvalues:
                    --  [1] v660 (ref)
                    --  [2] v659 (ref)
                    --  [3] TweenService (ref)

                    if v660 or not v659 then
                        return
                    end

                    v660 = true
                    local v662 = v659
                    TweenService:Create(v662, TweenInfo.new(0.5), { Size = UDim2.new(0, 0, 0, 40) }):Play()
                    task.wait(0.5)
                    v662:Destroy()

                    if v659 == v662 then
                        v659 = nil
                    end

                    v660 = false
                end)
            end

            WeaponSkinsGUI = MainScreenGui.WeaponSkinsGUI.Body.Wrapper.SkinView.Frame.Skins.Contents.ShopEntry

            for _, val_22 in WeaponSkinsGUI:GetChildren() do
                v622 = val_22:IsA("Frame")
                v622 = val_22:GetAttribute("SkinPack")

                if v622 and v622 then
                    bindSkinTooltip(val_22.info)
                end

                v622 = val_22.Name

                if v622 == "KirbyPack" then
                    v622 = val_22.Buy.MouseButton1Click
                    v622:Connect(function() -- line: 3364
                        GiftPrompt("KirbyPack", "Kirby Pack", false)
                    end)
                end

                v622 = val_22.Name

                if v622 == "ItemFrame" then
                    v622 = val_22.ItemList.Stim.Buy.MouseButton1Click
                    v622:Connect(function() -- line: 3370
                        GiftPrompt("SpawnStim", "Stim Purchase", false)
                    end)
                    v622 = val_22.ItemList.Armor.Buy.MouseButton1Click
                    v622:Connect(function() -- line: 3373
                        GiftPrompt("Armor", "Armor Purchase", false)
                    end)
                    v622 = val_22.ItemList.Aimview.Buy.MouseButton1Click
                    v622:Connect(function() -- line: 3376
                        GiftPrompt("Aimview", "Aimview Purchase", false)
                    end)
                    v622 = val_22.ItemList.SMG.Buy.MouseButton1Click
                    v622:Connect(function() -- line: 3379
                        GiftPrompt("SMG", "SMG Purchase", false)
                    end)
                    v622 = val_22.ItemList.Silencer.Buy.MouseButton1Click
                    v622:Connect(function() -- line: 3382
                        GiftPrompt("Silencer", "Silencer Purchase", false)
                    end)
                    v622 = val_22.ItemList.Flintlock.Buy.MouseButton1Click
                    v622:Connect(function() -- line: 3385
                        GiftPrompt("Flintlock", "Flintlock Purchase", false)
                    end)
                    v622 = val_22.ItemList.Katana.Buy.MouseButton1Click
                    v622:Connect(function() -- line: 3388
                        if _G.Notification then
                            _G.Notification("Katana is disabled due to an improvement.", 1)
                        end
                    end)
                    v622 = val_22.ItemList.HideDisplay.Buy.MouseButton1Click
                    v622:Connect(function() -- line: 3393
                        GiftPrompt("HideDisplay", "Display Name Hider", false)
                    end)
                end
            end

            OnClientEvent = MainGameEvent.OnClientEvent

            function v664(arg92, ...) -- line: 3399
                if arg92:lower() == "notification" then
                    _G.Notification(...)
                end
            end

            OnClientEvent:Connect(v664)
            task.spawn(function() -- line: 3405
                -- upvalues:
                --  [1] LocalPlayer (copy)
                --  [2] MainScreenGui (copy)
                --  [3] MainGameEvent (copy)

                task.wait(0.1)

                if LocalPlayer.DataFolder.Information.LowGFX.Value == true then
                    if _G.ShadersEnabled then
                        _G.Reduce_Lag = false
                        local Switch_39 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch
                        Switch_39.BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392)
                        local Switch_40 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch
                        Switch_40.Position = UDim2.new(0, 0, 0, 0)
                        local UIStroke_25 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch.UIStroke
                        UIStroke_25.Color = Color3.new(1, 0, 0.0156863)
                        MainGameEvent:FireServer("ChangeSettings", "LowGFX", false)
                        _G.Notification("Disable Shaders First")

                        return
                    end

                    if _G.Reduce_Lag then
                        return
                    end

                    _G.Reduce_Lag = true
                    local Switch_41 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch
                    Switch_41.BackgroundColor3 = Color3.new(0, 1, 0)
                    local Switch_42 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch
                    Switch_42.Position = UDim2.new(0.5, 0, 0, 0)
                    local UIStroke_26 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch.UIStroke
                    UIStroke_26.Color = Color3.new(0, 1, 0)

                    if not _G.LowGFXCache then
                        _G.LowGFXCache = {}
                    end

                    local function Apply(arg93) -- line: 3431
                        if
                            arg93:IsA("BasePart")
                            and not arg93:IsDescendantOf(workspace.Players)
                            and arg93.Material ~= Enum.Material.Snow
                        then
                            if not _G.LowGFXCache[arg93] then
                                _G.LowGFXCache[arg93] = arg93.Material
                            end

                            arg93.Material = Enum.Material.SmoothPlastic
                        end
                    end

                    for _, val_23 in ipairs(workspace:GetDescendants()) do
                        Apply(val_23)
                    end

                    workspace.DescendantAdded:Connect(function(descendant_2: Instance) -- line: 3444
                        -- upvalues:
                        --  [1] Apply (copy)

                        Apply(descendant_2)
                    end)
                    local SnowBlock_3 = _G.SnowBlock

                    if _G.Snowing and SnowBlock_3 then
                        SnowBlock_3.Parent = nil
                    end
                end
            end)
            Promotion = MainScreenGui.Promotion.Close.Activated

            function v680() -- line: 3455
                -- upvalues:
                --  [1] MainScreenGui (copy)

                MainScreenGui.Promotion.Visible = false
            end

            Promotion:Connect(v680)
            Crew_14 = MainScreenGui.Crew.Settings.Frame.CloseButton.Activated

            function v681() -- line: 3459
                -- upvalues:
                --  [1] MainScreenGui (copy)

                MainScreenGui.Crew.Settings.Visible = false
            end

            Crew_14:Connect(v681)
            DataFolder_2 = LocalPlayer.DataFolder.Information.Headless.Value

            if DataFolder_2 == true then
                Crew_15 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch
                Crew_15.BackgroundColor3 = Color3.new(0, 1, 0)
                Crew_16 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch
                v622 = 0
                Crew_16.Position = UDim2.new(0.5, 0, 0, v622)
                Crew_17 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch.UIStroke
                v621 = 0
                Crew_17.Color = Color3.new(0, 1, v621)
            end

            DataFolder_3 = LocalPlayer.DataFolder.Information.Korblox.Value

            if DataFolder_3 == true then
                Crew_18 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch
                Crew_18.BackgroundColor3 = Color3.new(0, 1, 0)
                Crew_19 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch
                v622 = 0
                Crew_19.Position = UDim2.new(0.5, 0, 0, v622)
                Crew_20 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch.UIStroke
                v621 = 0
                Crew_20.Color = Color3.new(0, 1, v621)
            end

            SpawnTipJar = LocalPlayer.DataFolder.Information:FindFirstChild("SpawnTipJar")

            if SpawnTipJar then
                if SpawnTipJar.Value then
                    SpawnWithTipJar = MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch
                    SpawnWithTipJar.BackgroundColor3 = Color3.new(0, 1, 0)
                    SpawnWithTipJar_1 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch
                    SpawnWithTipJar_1.Position = UDim2.new(0.5, 0, 0, 0)
                    SpawnWithTipJar_2 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch.UIStroke
                    SpawnWithTipJar_2.Color = Color3.new(0, 1, 0)
                else
                    SpawnWithTipJar_3 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch
                    SpawnWithTipJar_3.BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392)
                    SpawnWithTipJar_4 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch
                    SpawnWithTipJar_4.Position = UDim2.new(0, 0, 0, 0)
                    SpawnWithTipJar_5 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch.UIStroke
                    SpawnWithTipJar_5.Color = Color3.new(1, 0, 0.0156863)
                end
            end

            Time_1 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Time
            t_115 = { Morning = 8, Sunset = 18, Night = 4 }

            for key_38, val_24 in pairs(t_115) do
                Time_1[key_38].MouseButton1Click:Connect(function() -- line: 3497
                    -- upvalues:
                    --  [1] val_24 (copy)
                    --  [2] key_38 (copy)

                    game.Lighting.ClockTime = val_24
                    require(game.ReplicatedStorage:WaitForChild("ClientSettingsStore")).Set(
                        "Time",
                        key_38
                    )
                end)
            end

            function v696() -- line: 3502
                -- upvalues:
                --  [1] t_115 (copy)

                local v695 = require(game.ReplicatedStorage:WaitForChild("ClientSettingsStore")).Get(
                    "Time",
                    nil
                )

                if v695 and t_115[v695] then
                    task.wait(3)
                    game.Lighting.ClockTime = t_115[v695]
                end
            end

            task.spawn(v696)
            Value_9 = LocalPlayer_2.DataFolder.Information:WaitForChild("Color").Value

            if Value_9 then
                v698 = game.Lighting.ColorCorrection
                v698.Enabled = true
                v699 = game.Lighting.ColorCorrection
                v699.Saturation = 1
                Crew_21 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ColorCorrection.SwitchFrame.Switch
                v700 = 0
                v701 = 1
                Crew_21.BackgroundColor3 = Color3.new(v700, v701, 0)
                Crew_22 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ColorCorrection.SwitchFrame.Switch.UIStroke
                v700 = 0
                v701 = 1
                Crew_22.Color = Color3.new(v700, v701, 0.0313725)
                Crew_23 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ColorCorrection.SwitchFrame.Switch
                v700 = 0.5
                v701 = 0
                Crew_23.Position = UDim2.new(v700, v701, 0, 0)
            end

            OnClientEvent_1 = MainGameEvent.OnClientEvent

            function v700(arg95, arg96) -- line: 3523
                if arg95 == "LoadColor" and arg96 then
                    game.Lighting.ColorCorrection.Enabled = true
                    game.Lighting.ColorCorrection.Saturation = 1
                end
            end

            OnClientEvent_1:Connect(v700)
            Crew_24 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ColorCorrection.SwitchFrame.TextButton.Activated

            function v700() -- line: 3530
                -- upvalues:
                --  [1] Value_9 (ref)
                --  [2] MainGameEvent (copy)
                --  [3] TweenService (copy)
                --  [4] MainScreenGui (copy)

                Value_9 = not Value_9
                MainGameEvent:FireServer("ChangeSettings", "Color", Value_9)

                if Value_9 then
                    game.Lighting.ColorCorrection.Enabled = true
                    game.Lighting.ColorCorrection.Saturation = 1
                    TweenService:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ColorCorrection.SwitchFrame.Switch,
                        TweenInfo.new(0.5),
                        { BackgroundColor3 = Color3.new(0, 1, 0) }
                    ):Play()
                    TweenService:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ColorCorrection.SwitchFrame.Switch.UIStroke,
                        TweenInfo.new(0.5),
                        { Color = Color3.new(0, 1, 0.0313725) }
                    ):Play()
                    TweenService:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ColorCorrection.SwitchFrame.Switch,
                        TweenInfo.new(0.5),
                        { Position = UDim2.new(0.5, 0, 0, 0) }
                    ):Play()

                    return
                end

                game.Lighting.ColorCorrection.Enabled = true
                game.Lighting.ColorCorrection.Saturation = 0.1
                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ColorCorrection.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
                ):Play()
                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ColorCorrection.SwitchFrame.Switch.UIStroke,
                    TweenInfo.new(0.5),
                    { Color = Color3.new(1, 0, 0.0156863) }
                ):Play()
                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ColorCorrection.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { Position = UDim2.new(0, 0, 0, 0) }
                ):Play()
            end

            Crew_24:Connect(v700)
            v708 = false
            local Switch_47 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.FPSBoost.SwitchFrame.Switch
            v700 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.FPSBoost.SwitchFrame.TextButton.MouseButton1Click
            v700:Connect(function() -- line: 3567
                -- upvalues:
                --  [1] v708 (ref)
                --  [2] Switch_47 (copy)

                if v708 then
                    return
                end

                v708 = true
                _G.Reduce_Lag = not _G.Reduce_Lag
                require(game.ReplicatedStorage:WaitForChild("ClientSettingsStore")).Set(
                    "FPSBoost",
                    if _G.Reduce_Lag ~= true then false else true
                )

                if _G.Reduce_Lag then
                    game.Lighting.GlobalShadows = false
                    game.Lighting.FogEnd = 9999999827968
                    Switch_47.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
                    Switch_47.Position = UDim2.new(0.5, 0, 0, 0)
                    Switch_47.UIStroke.Color = Color3.new(0, 1, 0)
                else
                    game.Lighting.GlobalShadows = true
                    game.Lighting.FogEnd = 500
                    Switch_47.BackgroundColor3 = Color3.fromRGB(214, 46, 46)
                    Switch_47.Position = UDim2.new(0, 0, 0, 0)
                    Switch_47.UIStroke.Color = Color3.new(1, 0, 0.0156863)
                end

                wait(0.2)
                v708 = false
            end)
            v700 = task.spawn

            function v701() -- line: 3593
                -- upvalues:
                --  [1] Switch_47 (copy)

                if
                    require(game.ReplicatedStorage:WaitForChild("ClientSettingsStore")).Get(
                        "FPSBoost",
                        false
                    ) == true
                    and not _G.Reduce_Lag
                then
                    task.wait(1)
                    _G.Reduce_Lag = true
                    game.Lighting.GlobalShadows = false
                    game.Lighting.FogEnd = 9999999827968
                    local v714 = Switch_47
                    v714.BackgroundColor3 = Color3.new(0, 1, 0)
                    v714.Position = UDim2.new(0.5, 0, 0, 0)
                    v714.UIStroke.Color = Color3.new(0, 1, 0)
                end
            end

            v700(v701)
            v700 = false
            v701 = {}
            local Shaders = LocalPlayer_2.DataFolder.Information:WaitForChild("Shaders")
            local LowGFX = LocalPlayer_2.DataFolder.Information:WaitForChild("LowGFX")
            v700 = Shaders.Value
            _G.ShadersEnabled = v700
            local t_122 = {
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
            local _

            _ = function() --[[ isLowGFXEnabled ]] -- line: 3629
                -- upvalues:
                --  [1] LowGFX (copy)

                return _G.Reduce_Lag == true or LowGFX.Value == true
            end

            if
                (if _G.Reduce_Lag ~= true then if LowGFX.Value ~= true then false else true else true)
                and v700
            then
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                    0,
                    1,
                    0
                )
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.UIStroke.Color = Color3.new(
                    0,
                    1,
                    0.0313725
                )
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.Position = UDim2.new(
                    0.5,
                    0,
                    0,
                    0
                )

                for _, val_25 in pairs(Lighting:GetChildren()) do
                    if val_25.Name == "ShaderEffect" then
                        val_25:Destroy()
                    end
                end

                v701 = {}
                Lighting.Brightness = t_122.Brightness
                Lighting.GlobalShadows = t_122.GlobalShadows
                Lighting.OutdoorAmbient = t_122.OutdoorAmbient
                Lighting.EnvironmentDiffuseScale = t_122.EnvironmentDiffuseScale
                Lighting.EnvironmentSpecularScale = t_122.EnvironmentSpecularScale
                Lighting.ShadowSoftness = t_122.ShadowSoftness
                Lighting.Ambient = t_122.Ambient
                Lighting.ClockTime = t_122.ClockTime
                Lighting.GeographicLatitude = t_122.GeographicLatitude
                Lighting.FogColor = t_122.FogColor
                Lighting.FogEnd = t_122.FogEnd
                Lighting.FogStart = t_122.FogStart
                ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")
                ColorCorrectionEffect.Name = "ShaderEffect"
                ColorCorrectionEffect.Brightness = 0.02
                ColorCorrectionEffect.Contrast = 0.15
                ColorCorrectionEffect.Saturation = 0.2
                ColorCorrectionEffect.TintColor = Color3.new(1, 0.98, 0.95)
                ColorCorrectionEffect.Parent = Lighting
                BloomEffect = Instance.new("BloomEffect")
                BloomEffect.Name = "ShaderEffect"
                BloomEffect.Intensity = 0.15
                BloomEffect.Size = 24
                BloomEffect.Threshold = 0.8
                BloomEffect.Parent = Lighting
                Atmosphere = Instance.new("Atmosphere")
                Atmosphere.Name = "ShaderEffect"
                Atmosphere.Density = 0.15
                Atmosphere.Offset = 0.3
                Atmosphere.Color = Color3.new(0.8, 0.85, 1)
                Atmosphere.Decay = Color3.new(0.5, 0.5, 0.5)
                Atmosphere.Glare = 0.2
                Atmosphere.Haze = 0.1
                Atmosphere.Parent = Lighting

                function ShaderApplyIDK(u1: userdata) -- line: 3685
                    -- upvalues:
                    --  [1] v701 (ref)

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

                            local Name_7 = val_26.Material.Name

                            if Name_7 == "Wood" or Name_7 == "WoodPlanks" then
                                val_26.Material = Enum.Material.Wood
                                val_26.Reflectance = math.min(val_26.Reflectance + 0.05, 0.2)
                            elseif Name_7 == "Metal" or Name_7 == "SmoothMetal" then
                                val_26.Material = Enum.Material.Metal
                                val_26.Reflectance = math.min(val_26.Reflectance + 0.15, 0.4)
                            elseif Name_7 == "Glass" then
                                val_26.Material = Enum.Material.Glass
                                val_26.Transparency = math.min(val_26.Transparency + 0.1, 0.7)
                                val_26.Reflectance = math.min(val_26.Reflectance + 0.2, 0.5)
                            elseif Name_7 == "Concrete" then
                                val_26.Material = Enum.Material.Concrete
                                val_26.Reflectance = math.min(val_26.Reflectance + 0.03, 0.1)
                            elseif Name_7 == "Plastic" or Name_7 == "SmoothPlastic" then
                                val_26.Material = Enum.Material.Plastic
                                val_26.Reflectance = math.min(val_26.Reflectance + 0.1, 0.3)
                            elseif Name_7 == "Marble" or Name_7 == "Stone" then
                                val_26.Material = Enum.Material.Slate
                                val_26.Reflectance = math.min(val_26.Reflectance + 0.05, 0.15)
                            else
                                val_26.Material = Enum.Material.SmoothPlastic
                                val_26.Reflectance = math.min(val_26.Reflectance + 0.1, 0.25)
                            end

                            table.insert(v701, val_26)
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

                if not ShaderApplyIDK and v700 then
                    v700 = false
                    _G.ShadersEnabled = false
                    MainGameEvent:FireServer("ChangeSettings", "Shaders", false)
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0.839216,
                        0.180392,
                        0.180392
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.UIStroke.Color = Color3.new(
                        1,
                        0,
                        0.0156863
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.Position = UDim2.new(
                        0,
                        0,
                        0,
                        0
                    )
                end
            end

            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.TextButton.Activated:Connect(
                function() -- line: 3743
                    -- upvalues:
                    --  [1] LowGFX (copy)
                    --  [2] v700 (ref)
                    --  [3] MainGameEvent (copy)
                    --  [4] TweenService (copy)
                    --  [5] MainScreenGui (copy)
                    --  [6] Lighting (copy)
                    --  [7] v701 (ref)
                    --  [8] t_122 (copy)

                    if not (_G.Reduce_Lag == true or LowGFX.Value == true) and not v700 then
                        _G.Notification("Shaders can only be enabled when LowGFX mode is on")

                        return
                    end

                    v700 = not v700
                    _G.ShadersEnabled = v700
                    MainGameEvent:FireServer("ChangeSettings", "Shaders", v700)

                    if v700 then
                        TweenService:Create(
                            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch,
                            TweenInfo.new(0.5),
                            { BackgroundColor3 = Color3.new(0, 1, 0) }
                        ):Play()
                        TweenService:Create(
                            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.UIStroke,
                            TweenInfo.new(0.5),
                            { Color = Color3.new(0, 1, 0.0313725) }
                        ):Play()
                        TweenService:Create(
                            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch,
                            TweenInfo.new(0.5),
                            { Position = UDim2.new(0.5, 0, 0, 0) }
                        ):Play()

                        for _, val_27 in pairs(Lighting:GetChildren()) do
                            if val_27.Name == "ShaderEffect" then
                                val_27:Destroy()
                            end
                        end

                        v701 = {}
                        Lighting.Brightness = t_122.Brightness
                        Lighting.GlobalShadows = t_122.GlobalShadows
                        Lighting.OutdoorAmbient = t_122.OutdoorAmbient
                        Lighting.EnvironmentDiffuseScale = t_122.EnvironmentDiffuseScale
                        Lighting.EnvironmentSpecularScale = t_122.EnvironmentSpecularScale
                        Lighting.ShadowSoftness = t_122.ShadowSoftness
                        Lighting.Ambient = t_122.Ambient
                        Lighting.ClockTime = t_122.ClockTime
                        Lighting.GeographicLatitude = t_122.GeographicLatitude
                        Lighting.FogColor = t_122.FogColor
                        Lighting.FogEnd = t_122.FogEnd
                        Lighting.FogStart = t_122.FogStart
                        local ColorCorrectionEffect_1 = Instance.new("ColorCorrectionEffect")
                        ColorCorrectionEffect_1.Name = "ShaderEffect"
                        ColorCorrectionEffect_1.Brightness = 0.02
                        ColorCorrectionEffect_1.Contrast = 0.15
                        ColorCorrectionEffect_1.Saturation = 0.2
                        ColorCorrectionEffect_1.TintColor = Color3.new(1, 0.98, 0.95)
                        ColorCorrectionEffect_1.Parent = Lighting
                        local BloomEffect_1 = Instance.new("BloomEffect")
                        BloomEffect_1.Name = "ShaderEffect"
                        BloomEffect_1.Intensity = 0.15
                        BloomEffect_1.Size = 24
                        BloomEffect_1.Threshold = 0.8
                        BloomEffect_1.Parent = Lighting
                        local Atmosphere_1 = Instance.new("Atmosphere")
                        Atmosphere_1.Name = "ShaderEffect"
                        Atmosphere_1.Density = 0.15
                        Atmosphere_1.Offset = 0.3
                        Atmosphere_1.Color = Color3.new(0.8, 0.85, 1)
                        Atmosphere_1.Decay = Color3.new(0.5, 0.5, 0.5)
                        Atmosphere_1.Glare = 0.2
                        Atmosphere_1.Haze = 0.1
                        Atmosphere_1.Parent = Lighting

                        local function ShaderApplyIDK_1(u2: userdata) --[[ ShaderApplyIDK ]] -- line: 3812
                            -- upvalues:
                            --  [1] v701 (ref)

                            if not u2 then
                                return
                            end

                            for _, val_28 in pairs(u2:GetDescendants()) do
                                if val_28:IsA("BasePart") and val_28.Transparency < 0.5 then
                                    if not val_28:GetAttribute("OriginalMaterial") then
                                        val_28:SetAttribute(
                                            "OriginalMaterial",
                                            val_28.Material.Name
                                        )
                                    end

                                    if not val_28:GetAttribute("OriginalReflectance") then
                                        val_28:SetAttribute(
                                            "OriginalReflectance",
                                            val_28.Reflectance
                                        )
                                    end

                                    local Name_8 = val_28.Material.Name

                                    if Name_8 == "Wood" or Name_8 == "WoodPlanks" then
                                        val_28.Material = Enum.Material.Wood
                                        val_28.Reflectance = math.min(
                                            val_28.Reflectance + 0.05,
                                            0.2
                                        )
                                    elseif Name_8 == "Metal" or Name_8 == "SmoothMetal" then
                                        val_28.Material = Enum.Material.Metal
                                        val_28.Reflectance = math.min(
                                            val_28.Reflectance + 0.15,
                                            0.4
                                        )
                                    elseif Name_8 == "Glass" then
                                        val_28.Material = Enum.Material.Glass
                                        val_28.Transparency = math.min(
                                            val_28.Transparency + 0.1,
                                            0.7
                                        )
                                        val_28.Reflectance = math.min(val_28.Reflectance + 0.2, 0.5)
                                    elseif Name_8 == "Concrete" then
                                        val_28.Material = Enum.Material.Concrete
                                        val_28.Reflectance = math.min(
                                            val_28.Reflectance + 0.03,
                                            0.1
                                        )
                                    elseif Name_8 == "Plastic" or Name_8 == "SmoothPlastic" then
                                        val_28.Material = Enum.Material.Plastic
                                        val_28.Reflectance = math.min(val_28.Reflectance + 0.1, 0.3)
                                    elseif Name_8 == "Marble" or Name_8 == "Stone" then
                                        val_28.Material = Enum.Material.Slate
                                        val_28.Reflectance = math.min(
                                            val_28.Reflectance + 0.05,
                                            0.15
                                        )
                                    else
                                        val_28.Material = Enum.Material.SmoothPlastic
                                        val_28.Reflectance = math.min(
                                            val_28.Reflectance + 0.1,
                                            0.25
                                        )
                                    end

                                    table.insert(v701, val_28)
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
                            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch,
                            TweenInfo.new(0.5),
                            { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
                        ):Play()
                        TweenService:Create(
                            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.UIStroke,
                            TweenInfo.new(0.5),
                            { Color = Color3.new(1, 0, 0.0156863) }
                        ):Play()
                        TweenService:Create(
                            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch,
                            TweenInfo.new(0.5),
                            { Position = UDim2.new(0, 0, 0, 0) }
                        ):Play()

                        for _, val_29 in pairs(Lighting:GetChildren()) do
                            if val_29.Name == "ShaderEffect" then
                                val_29:Destroy()
                            end
                        end

                        for _, val_30 in pairs(v701) do
                            if val_30 and val_30.Parent then
                                local OriginalMaterial = val_30:GetAttribute("OriginalMaterial")

                                if OriginalMaterial then
                                    local Success_3, Result_3 = pcall(function() -- line: 3880
                                        -- upvalues:
                                        --  [1] OriginalMaterial (copy)

                                        return Enum.Material[OriginalMaterial]
                                    end)

                                    if Success_3 then
                                        val_30.Material = Result_3
                                    end
                                end

                                local OriginalReflectance = val_30:GetAttribute(
                                    "OriginalReflectance"
                                )

                                if OriginalReflectance then
                                    val_30.Reflectance = OriginalReflectance
                                else
                                    val_30.Reflectance = math.max(val_30.Reflectance - 0.1, 0)
                                end
                            end
                        end

                        v701 = {}
                        Lighting.Brightness = t_122.Brightness
                        Lighting.GlobalShadows = t_122.GlobalShadows
                        Lighting.OutdoorAmbient = t_122.OutdoorAmbient
                        Lighting.EnvironmentDiffuseScale = t_122.EnvironmentDiffuseScale
                        Lighting.EnvironmentSpecularScale = t_122.EnvironmentSpecularScale
                        Lighting.ShadowSoftness = t_122.ShadowSoftness
                        Lighting.Ambient = t_122.Ambient
                        Lighting.ClockTime = t_122.ClockTime
                        Lighting.GeographicLatitude = t_122.GeographicLatitude
                        Lighting.FogColor = t_122.FogColor
                        Lighting.FogEnd = t_122.FogEnd
                        Lighting.FogStart = t_122.FogStart
                    end
                end
            )
            local Report = MainScreenGui.Report
            local ReportFrame = Report.ReportFrame
            local ScrollingFrame_4 = ReportFrame.ScrollingFrame
            local Template_5 = ScrollingFrame_4.Template
            local SelectReport = Report.SelectReport
            local SelectedPlr = SelectReport.SelectedPlr
            local ReportSent = Report.ReportSent
            v730 = nil
            local SearchBar = ReportFrame.SearchBar

            local function refreshReportList() -- line: 3923
                -- upvalues:
                --  [1] ScrollingFrame_4 (copy)
                --  [2] SearchBar (copy)
                --  [3] LocalPlayer (copy)
                --  [4] Template_5 (copy)
                --  [5] SelectedPlr (copy)
                --  [6] v730 (ref)
                --  [7] ReportFrame (copy)
                --  [8] SelectReport (copy)

                for _, child_13 in ipairs(ScrollingFrame_4:GetChildren()) do
                    if child_13:IsA("Frame") and child_13.Name ~= "Template" then
                        child_13:Destroy()
                    end
                end

                local players = game.Players:GetPlayers()
                table.sort(players, function(arg97, arg98) -- line: 3930
                    return arg97.Name:lower() < arg98.Name:lower() and true
                end)
                local v734 = SearchBar.Text:lower()

                for _, val_31 in ipairs(players) do
                    if val_31 ~= LocalPlayer then
                        if val_31.DisplayName:lower():find(v734) or val_31.Name:lower():find(v734) then
                            local v737 = Template_5:Clone()
                            v737.Name = val_31.Name
                            v737.UserID.Text = tostring(val_31.UserId)
                            v737.PlayerName.Text = val_31.DisplayName .. " (@" .. val_31.Name .. ")"
                            v737.PlayerAvatar.Image = "rbxthumb://type=AvatarHeadShot&id=" .. val_31.UserId .. "&w=150&h=150"
                            v737.Visible = true
                            v737.Parent = ScrollingFrame_4
                            v737.Report.MouseButton1Click:Connect(function() -- line: 3948
                                -- upvalues:
                                --  [1] SelectedPlr (ref)
                                --  [2] val_31 (copy)
                                --  [3] v730 (ref)
                                --  [4] ReportFrame (ref)
                                --  [5] SelectReport (ref)

                                SelectedPlr.Visible = true
                                SelectedPlr.UserID.Text = tostring(val_31.UserId)
                                SelectedPlr.PlayerName.Text = val_31.DisplayName .. " (@" .. val_31.Name .. ")"
                                SelectedPlr.AvatarIcon.Image = "rbxthumb://type=AvatarHeadShot&id=" .. val_31.UserId .. "&w=150&h=150"
                                v730 = val_31
                                ReportFrame.Visible = false
                                SelectReport.Visible = true
                            end)
                        end
                    end
                end
            end

            local Report_1 = MainScreenGui.Crew.BottomLeft.Frame.Report
            MainScreenGui.Crew.BottomLeft.Frame.VC.MouseButton1Click:Connect(function() -- line: 3963
                -- upvalues:
                --  [1] MainScreenGui (copy)

                MainScreenGui.ServerVCJoin.Visible = not MainScreenGui.ServerVCJoin.Visible
            end)
            MainScreenGui.ServerVCJoin.Close.MouseButton1Click:Connect(function() -- line: 3966
                -- upvalues:
                --  [1] MainScreenGui (copy)

                MainScreenGui.ServerVCJoin.Visible = false
            end)
            SearchBar:GetPropertyChangedSignal("Text"):Connect(function() -- line: 3969
                -- upvalues:
                --  [1] refreshReportList (copy)

                refreshReportList()
            end)

            local function submitPlayerReport(arg99) -- line: 3972
                -- upvalues:
                --  [1] v730 (ref)
                --  [2] MainGameEvent (copy)
                --  [3] SelectedPlr (copy)
                --  [4] SelectReport (copy)
                --  [5] ReportFrame (copy)
                --  [6] ReportSent (copy)
                --  [7] TweenService (copy)
                --  [8] refreshReportList (copy)

                local v738 = v730

                if v738 then
                    MainGameEvent:FireServer("REPORT_PLAYER", v738, arg99)
                    v730 = nil
                    SelectedPlr.Visible = false
                    SelectReport.Visible = false
                    ReportFrame.Visible = false
                    ReportSent.Visible = true
                    task.wait(2)
                    local tweenInfo_90 = TweenInfo.new(
                        0.5,
                        Enum.EasingStyle.Quad,
                        Enum.EasingDirection.Out
                    )
                    local v740 = TweenService:Create(
                        ReportSent,
                        tweenInfo_90,
                        { Position = UDim2.new(3.394, 0, -0.322, 0) }
                    )
                    v740:Play()
                    v740.Completed:Connect(function() -- line: 3988
                        -- upvalues:
                        --  [1] ReportSent (ref)
                        --  [2] ReportFrame (ref)
                        --  [3] refreshReportList (ref)

                        ReportSent.Visible = false
                        ReportSent.Position = UDim2.new(0.224, 0, -0.375, 0)
                        ReportFrame.Visible = true
                        refreshReportList()
                    end)
                end
            end

            Report_1.MouseButton1Click:Connect(function() -- line: 3996
                local ReportSystem = game:GetService("Players").LocalPlayer:WaitForChild(
                    "PlayerGui"
                ):FindFirstChild("ReportSystem")

                if ReportSystem and ReportSystem:FindFirstChild("Main") then
                    ReportSystem.Main.Visible = not ReportSystem.Main.Visible
                end
            end)
            ReportFrame.Parent.CloseButton.MouseButton1Click:Connect(function() -- line: 4005
                -- upvalues:
                --  [1] Report (copy)
                --  [2] ReportFrame (copy)
                --  [3] SelectReport (copy)
                --  [4] ReportSent (copy)
                --  [5] ScrollingFrame_4 (copy)

                Report.Visible = false
                ReportFrame.Visible = false
                SelectReport.Visible = false
                ReportSent.Visible = false

                for _, child_14 in ipairs(ScrollingFrame_4:GetChildren()) do
                    if child_14:IsA("Frame") and child_14.Name ~= "Template" then
                        child_14:Destroy()
                    end
                end
            end)
            wait(5)
            ScrollingFrame_5 = SelectReport.ScrollingFrame
            ScrollingFrame_5.AimManipulation.ImageButton.MouseButton1Click:Connect(function() -- line: 4019
                -- upvalues:
                --  [1] submitPlayerReport (copy)

                submitPlayerReport("AimManipulation")
            end)
            ScrollingFrame_5.Teleport.ImageButton.MouseButton1Click:Connect(function() -- line: 4022
                -- upvalues:
                --  [1] submitPlayerReport (copy)

                submitPlayerReport("Teleport")
            end)
            ScrollingFrame_5.Flying.ImageButton.MouseButton1Click:Connect(function() -- line: 4025
                -- upvalues:
                --  [1] submitPlayerReport (copy)

                submitPlayerReport("Flying")
            end)
            local Other = ScrollingFrame_5.Other
            Other.ImageButton.MouseButton1Click:Connect(function() -- line: 4029
                -- upvalues:
                --  [1] Other (copy)
                --  [2] submitPlayerReport (copy)

                local Text_3 = Other.NOTE.Text

                if Text_3 and Text_3 ~= "" then
                    submitPlayerReport(Text_3)
                    Other.NOTE.Text = ""
                end
            end)
            v743 = SelectReport:GetPropertyChangedSignal("Visible")
            v743:Connect(function() -- line: 4036
                -- upvalues:
                --  [1] SelectReport (copy)
                --  [2] Other (copy)

                if not SelectReport.Visible then
                    Other.NOTE.Text = ""
                end
            end)

            while true do
                v743 = _G.Reduce_Lag

                if v743 == false then
                    wait(1)
                    continue
                end

                wait(60)
            end
        else
            v613 = false
            Crew_7 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ShowTags.Label
            Crew_7.Text = "Show Tags"
            Crew_8 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ShowTags.SwitchFrame.Switch
            local tweenInfo_91 = TweenInfo.new(0.5)
            t_109 = { BackgroundColor3 = nil }
            v700 = 0.839216
            v701 = 0.180392
            t_109.BackgroundColor3 = Color3.new(v700, v701, 0.180392)
            TweenService:Create(Crew_8, tweenInfo_91, t_109):Play()
            Crew_9 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ShowTags.SwitchFrame.Switch.UIStroke
            local tweenInfo_92 = TweenInfo.new(0.5)
            t_110 = { Color = nil }
            v700 = 1
            v701 = 0
            t_110.Color = Color3.new(v700, v701, 0.0156863)
            TweenService:Create(Crew_9, tweenInfo_92, t_110):Play()
            Crew_10 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ShowTags.SwitchFrame.Switch
            local tweenInfo_93 = TweenInfo.new(0.5)
            t_111 = { Position = nil }
            v700 = 0
            v701 = 0
            t_111.Position = UDim2.new(v700, v701, 0, 0)
            TweenService:Create(Crew_10, tweenInfo_93, t_111):Play()
            AntiFling = LocalPlayer_2.DataFolder.Information:FindFirstChild("AntiFling")

            if AntiFling then
                if AntiFling.Value == true then
                    Crew_11 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.Switch
                    Crew_11.BackgroundColor3 = Color3.new(0, 1, 0)
                    Crew_11.Position = UDim2.new(0.5, 0, 0, 0)
                    New_59 = Color3.new
                    local UIStroke_36 = Crew_11.UIStroke
                    New_59 = New_59(0, 1, 0)
                    UIStroke_36.Color = New_59

                    function v640() -- line: 3156
                        -- upvalues:
                        --  [1] LocalPlayer_2 (copy)

                        local Humanoid_10 = (LocalPlayer_2.Character or LocalPlayer_2.CharacterAdded:Wait()):WaitForChild(
                            "Humanoid",
                            10
                        )

                        if Humanoid_10 then
                            Humanoid_10:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
                            Humanoid_10:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
                            Humanoid_10:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false)
                        end
                    end

                    task.spawn(v640)
                end
            end

            Crew_12 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.TextButton.Activated

            function v644() -- line: 3168
                -- upvalues:
                --  [1] MainScreenGui (copy)
                --  [2] MainGameEvent (copy)

                local TextButton_3 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.TextButton
                TextButton_3.Active = false
                local LocalPlayer_4 = game.Players.LocalPlayer
                local v745 = LocalPlayer_4:FindFirstChild("DataFolder")

                if not v745 then
                    warn(">> Datafolder not found for player.")
                    TextButton_3.Active = true

                    return
                end

                local v746 = v745:FindFirstChild("Information")

                if not v746 then
                    warn(">> Data information not found for player.")
                    TextButton_3.Active = true

                    return
                end

                v745 = v746:FindFirstChild("AntiFling")

                if not v745 then
                    v745 = Instance.new("BoolValue")
                    v745.Name = "AntiFling"
                    v745.Value = false
                    v745.Parent = v746
                end

                v745.Value = not v745.Value
                MainGameEvent:FireServer("ChangeSettings", "AntiFling", v745.Value)
                local v747

                if v745.Value then
                    v746 = LocalPlayer_4.Character or LocalPlayer_4.CharacterAdded:Wait()
                    v747 = v746:WaitForChild("Humanoid")
                    v747:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
                    v747:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
                    v747:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false)
                    task.delay(0.01, function() -- line: 3205
                        -- upvalues:
                        --  [1] TextButton_3 (copy)
                        --  [2] MainScreenGui (ref)

                        TextButton_3.Active = true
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
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.Switch.UIStroke.Color = Color3.new(
                            0,
                            1,
                            0
                        )
                    end)

                    return
                end

                v747 = LocalPlayer_4.Character or LocalPlayer_4.CharacterAdded:Wait()
                local Humanoid_11 = v747:WaitForChild("Humanoid")
                Humanoid_11:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
                Humanoid_11:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
                Humanoid_11:SetStateEnabled(Enum.HumanoidStateType.GettingUp, true)
                task.delay(1, function() -- line: 3218
                    -- upvalues:
                    --  [1] TextButton_3 (copy)
                    --  [2] MainScreenGui (ref)

                    TextButton_3.Active = true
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
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.Switch.UIStroke.Color = Color3.new(
                        1,
                        0,
                        0.0156863
                    )
                end)
            end

            Crew_12:Connect(v644)
            Crew_13 = MainScreenGui.Crew.BottomLeft.Frame.Settings.Activated

            function v645() -- line: 3227
                -- upvalues:
                --  [1] MainScreenGui (copy)

                MainScreenGui.Crew.Settings.Visible = not MainScreenGui.Crew.Settings.Visible
            end

            Crew_13:connect(v645)

            function _G.Notification(arg100) -- line: 3230
                -- upvalues:
                --  [1] MainScreenGui (copy)
                --  [2] TweenService (copy)

                task.spawn(function() -- line: 3231
                    -- upvalues:
                    --  [1] arg100 (copy)
                    --  [2] MainScreenGui (ref)
                    --  [3] TweenService (ref)

                    local TextLabel_10 = Instance.new("TextLabel")
                    TextLabel_10.Size = UDim2.new(1, 0, 1, 0)
                    TextLabel_10.BackgroundColor3 = Color3.new(0.192157, 0.192157, 0.192157)
                    TextLabel_10.BackgroundTransparency = 0
                    TextLabel_10.Text = arg100
                    TextLabel_10.TextColor3 = Color3.new(0.956863, 0.956863, 0.956863)
                    TextLabel_10.TextStrokeTransparency = 0
                    TextLabel_10.TextStrokeColor3 = Color3.new(0.184314, 0.184314, 0.184314)
                    TextLabel_10.TextSize = 30
                    TextLabel_10.ZIndex = 10
                    TextLabel_10.Font = Enum.Font.Oswald
                    TextLabel_10.Parent = MainScreenGui.Notified
                    wait(1.6)
                    TweenService:Create(
                        TextLabel_10,
                        TweenInfo.new(2, Enum.EasingStyle.Linear),
                        { TextTransparency = 1, TextStrokeTransparency = 1 }
                    ):Play()
                    wait(2)
                    TextLabel_10:Destroy()
                end)
            end

            v647 = _G.Notification
            v647(
                "Welcome to /deshoodds " .. LocalPlayer_2.displayName .. "! Join Our Discord Server."
            )
            v650 = false

            function GiftPrompt(arg101, arg102, arg103) -- line: 3257
                -- upvalues:
                --  [1] v650 (ref)
                --  [2] MainScreenGui (copy)
                --  [3] LocalPlayer (copy)
                --  [4] MainGameEvent (copy)
                --  [5] Info_m (copy)

                if not v650 then
                    v650 = true
                    local GiftPrompt_1 = MainScreenGui.GiftPrompt
                    local Commands_1 = GiftPrompt_1.Commands.Title.TextLabel
                    local g_tostring_1 = tostring(arg102)
                    Commands_1.Text = g_tostring_1
                    GiftPrompt_1.Visible = true
                    local v752 = {}
                    local New_61 = Instance.new("BindableEvent")

                    local function CreatePlayers_1(arg104) --[[ CreatePlayers ]] -- line: 3268
                        -- upvalues:
                        --  [1] GiftPrompt_1 (copy)
                        --  [2] v752 (ref)
                        --  [3] LocalPlayer (ref)
                        --  [4] MainGameEvent (ref)
                        --  [5] Info_m (ref)
                        --  [6] arg101 (copy)
                        --  [7] arg103 (copy)
                        --  [8] New_61 (copy)

                        local v753 = GiftPrompt_1.Commands.PlayerList["Z:Player"]:Clone()
                        v753.Name = arg104.Name
                        v753.Visible = true
                        v753.Username.Text = arg104.Name
                        v753.Parent = GiftPrompt_1.Commands.PlayerList
                        table.insert(v752, arg104)

                        if arg104 ~= LocalPlayer then
                            v753.Buy.Text = "GIFT"
                            v753.Buy.BackgroundColor3 = Color3.new(0.133333, 0.72549, 1)
                        end

                        v753.Buy.MouseButton1Click:Connect(function() -- line: 3281
                            -- upvalues:
                            --  [1] MainGameEvent (ref)
                            --  [2] arg104 (copy)
                            --  [3] Info_m (ref)
                            --  [4] arg101 (ref)
                            --  [5] arg103 (ref)
                            --  [6] New_61 (ref)

                            MainGameEvent:FireServer(
                                "GamePurchase",
                                arg104.Name,
                                Info_m[arg101].GamepassIds[1],
                                Info_m[arg101].ProductId,
                                arg103,
                                arg101
                            )
                            New_61:Fire()
                        end)
                    end

                    for _, val_32 in pairs(game.Players:GetPlayers()) do
                        CreatePlayers_1(val_32)
                    end

                    local v755 = MainScreenGui.GiftPrompt.Close.Activated:connect(function() -- line: 3291
                        -- upvalues:
                        --  [1] New_61 (copy)

                        New_61:Fire()
                    end)
                    New_61.Event:Wait()
                    New_61:Destroy()
                    v755:Disconnect()

                    for _, val_33 in ipairs(GiftPrompt_1.Commands.PlayerList:GetChildren()) do
                        if val_33:IsA("Frame") and val_33.Name ~= "Z:Player" then
                            val_33:Destroy()
                        end
                    end

                    v752 = nil
                    MainScreenGui.GiftPrompt.Visible = false
                    v650 = false
                end
            end

            function bindSkinTooltip(arg105) -- line: 3311
                -- upvalues:
                --  [1] MainScreenGui (copy)
                --  [2] TweenService (copy)

                local v757 = nil
                local v758 = false
                arg105.InputBegan:Connect(function() -- line: 3314
                    -- upvalues:
                    --  [1] v757 (ref)
                    --  [2] v758 (ref)
                    --  [3] arg105 (copy)
                    --  [4] MainScreenGui (ref)
                    --  [5] TweenService (ref)

                    if v757 or v758 then
                        return
                    end

                    local TextLabel_11 = Instance.new("TextLabel")
                    TextLabel_11.Size = UDim2.new(0, 0, 0, 40)
                    TextLabel_11.BackgroundTransparency = 0
                    TextLabel_11.ClipsDescendants = true
                    TextLabel_11.BackgroundColor3 = Color3.new(1, 1, 1)
                    TextLabel_11.AnchorPoint = Vector2.new(0.5, 0.5)
                    TextLabel_11.Position = UDim2.new(
                        0,
                        arg105.AbsolutePosition.X,
                        0,
                        arg105.AbsolutePosition.Y
                    )
                    TextLabel_11.Font = Enum.Font.GothamBold
                    TextLabel_11.TextColor3 = Color3.new(1, 1, 1)
                    TextLabel_11.TextStrokeTransparency = 0
                    TextLabel_11.TextSize = 15
                    TextLabel_11.TextStrokeColor3 = Color3.new(0, 0, 0)
                    TextLabel_11.Text = arg105.NewTextValue.Value
                    local UICorner_2 = Instance.new("UICorner")
                    UICorner_2.CornerRadius = UDim.new(0.1, 0)
                    UICorner_2.Parent = TextLabel_11
                    TextLabel_11.Parent = MainScreenGui
                    v757 = TextLabel_11
                    TweenService:Create(
                        TextLabel_11,
                        TweenInfo.new(0.5),
                        { Size = UDim2.new(0, TextLabel_11.TextBounds.X + 25, 0, 40) }
                    ):Play()
                end)
                arg105.InputEnded:Connect(function() -- line: 3340
                    -- upvalues:
                    --  [1] v758 (ref)
                    --  [2] v757 (ref)
                    --  [3] TweenService (ref)

                    if v758 or not v757 then
                        return
                    end

                    v758 = true
                    local v760 = v757
                    TweenService:Create(v760, TweenInfo.new(0.5), { Size = UDim2.new(0, 0, 0, 40) }):Play()
                    task.wait(0.5)
                    v760:Destroy()

                    if v757 == v760 then
                        v757 = nil
                    end

                    v758 = false
                end)
            end

            WeaponSkinsGUI = MainScreenGui.WeaponSkinsGUI.Body.Wrapper.SkinView.Frame.Skins.Contents.ShopEntry

            for _, val_34 in WeaponSkinsGUI:GetChildren() do
                v701 = val_34:IsA("Frame")
                v701 = val_34:GetAttribute("SkinPack")

                if v701 and v701 then
                    v701 = bindSkinTooltip
                    v701(val_34.info)
                end

                v701 = val_34.Name

                if v701 == "KirbyPack" then
                    v701 = val_34.Buy.MouseButton1Click
                    v701:Connect(function() -- line: 3364
                        GiftPrompt("KirbyPack", "Kirby Pack", false)
                    end)
                end

                v701 = val_34.Name

                if v701 == "ItemFrame" then
                    v701 = val_34.ItemList.Stim.Buy.MouseButton1Click
                    v701:Connect(function() -- line: 3370
                        GiftPrompt("SpawnStim", "Stim Purchase", false)
                    end)
                    v701 = val_34.ItemList.Armor.Buy.MouseButton1Click
                    v701:Connect(function() -- line: 3373
                        GiftPrompt("Armor", "Armor Purchase", false)
                    end)
                    v701 = val_34.ItemList.Aimview.Buy.MouseButton1Click
                    v701:Connect(function() -- line: 3376
                        GiftPrompt("Aimview", "Aimview Purchase", false)
                    end)
                    v701 = val_34.ItemList.SMG.Buy.MouseButton1Click
                    v701:Connect(function() -- line: 3379
                        GiftPrompt("SMG", "SMG Purchase", false)
                    end)
                    v701 = val_34.ItemList.Silencer.Buy.MouseButton1Click
                    v701:Connect(function() -- line: 3382
                        GiftPrompt("Silencer", "Silencer Purchase", false)
                    end)
                    v701 = val_34.ItemList.Flintlock.Buy.MouseButton1Click
                    v701:Connect(function() -- line: 3385
                        GiftPrompt("Flintlock", "Flintlock Purchase", false)
                    end)
                    v701 = val_34.ItemList.Katana.Buy.MouseButton1Click
                    v701:Connect(function() -- line: 3388
                        if _G.Notification then
                            _G.Notification("Katana is disabled due to an improvement.", 1)
                        end
                    end)
                    v701 = val_34.ItemList.HideDisplay.Buy.MouseButton1Click
                    v701:Connect(function() -- line: 3393
                        GiftPrompt("HideDisplay", "Display Name Hider", false)
                    end)
                end
            end

            OnClientEvent = MainGameEvent.OnClientEvent

            function v664(arg106, ...) -- line: 3399
                if arg106:lower() == "notification" then
                    _G.Notification(...)
                end
            end

            OnClientEvent:Connect(v664)
            task.spawn(function() -- line: 3405
                -- upvalues:
                --  [1] LocalPlayer (copy)
                --  [2] MainScreenGui (copy)
                --  [3] MainGameEvent (copy)

                task.wait(0.1)

                if LocalPlayer.DataFolder.Information.LowGFX.Value == true then
                    if _G.ShadersEnabled then
                        _G.Reduce_Lag = false
                        local Switch_60 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch
                        Switch_60.BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392)
                        local Switch_61 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch
                        Switch_61.Position = UDim2.new(0, 0, 0, 0)
                        local UIStroke_39 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch.UIStroke
                        UIStroke_39.Color = Color3.new(1, 0, 0.0156863)
                        MainGameEvent:FireServer("ChangeSettings", "LowGFX", false)
                        _G.Notification("Disable Shaders First")

                        return
                    end

                    if _G.Reduce_Lag then
                        return
                    end

                    _G.Reduce_Lag = true
                    local Switch_62 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch
                    Switch_62.BackgroundColor3 = Color3.new(0, 1, 0)
                    local Switch_63 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch
                    Switch_63.Position = UDim2.new(0.5, 0, 0, 0)
                    local UIStroke_40 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch.UIStroke
                    UIStroke_40.Color = Color3.new(0, 1, 0)

                    if not _G.LowGFXCache then
                        _G.LowGFXCache = {}
                    end

                    local function Apply_1(arg107) --[[ Apply ]] -- line: 3431
                        if
                            arg107:IsA("BasePart")
                            and not arg107:IsDescendantOf(workspace.Players)
                            and arg107.Material ~= Enum.Material.Snow
                        then
                            if not _G.LowGFXCache[arg107] then
                                _G.LowGFXCache[arg107] = arg107.Material
                            end

                            arg107.Material = Enum.Material.SmoothPlastic
                        end
                    end

                    for _, val_35 in ipairs(workspace:GetDescendants()) do
                        Apply_1(val_35)
                    end

                    workspace.DescendantAdded:Connect(function(descendant_3: Instance) -- line: 3444
                        -- upvalues:
                        --  [1] Apply_1 (copy)

                        Apply_1(descendant_3)
                    end)
                    local SnowBlock_4 = _G.SnowBlock

                    if _G.Snowing and SnowBlock_4 then
                        SnowBlock_4.Parent = nil
                    end
                end
            end)
            Promotion = MainScreenGui.Promotion.Close.Activated

            function v680() -- line: 3455
                -- upvalues:
                --  [1] MainScreenGui (copy)

                MainScreenGui.Promotion.Visible = false
            end

            Promotion:Connect(v680)
            Crew_14 = MainScreenGui.Crew.Settings.Frame.CloseButton.Activated

            function v681() -- line: 3459
                -- upvalues:
                --  [1] MainScreenGui (copy)

                MainScreenGui.Crew.Settings.Visible = false
            end

            Crew_14:Connect(v681)
            DataFolder_2 = LocalPlayer.DataFolder.Information.Headless.Value

            if DataFolder_2 == true then
                Crew_15 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch
                v700 = 0
                Crew_15.BackgroundColor3 = Color3.new(0, 1, v700)
                Crew_16 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch
                v700 = 0
                v701 = 0
                Crew_16.Position = UDim2.new(0.5, 0, v700, v701)
                Crew_17 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch.UIStroke
                v700 = 0
                Crew_17.Color = Color3.new(0, 1, v700)
            end

            DataFolder_3 = LocalPlayer.DataFolder.Information.Korblox.Value

            if DataFolder_3 == true then
                Crew_18 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch
                v700 = 0
                Crew_18.BackgroundColor3 = Color3.new(0, 1, v700)
                Crew_19 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch
                v700 = 0
                v701 = 0
                Crew_19.Position = UDim2.new(0.5, 0, v700, v701)
                Crew_20 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch.UIStroke
                v700 = 0
                Crew_20.Color = Color3.new(0, 1, v700)
            end

            SpawnTipJar = LocalPlayer.DataFolder.Information:FindFirstChild("SpawnTipJar")

            if SpawnTipJar then
                if SpawnTipJar.Value then
                    SpawnWithTipJar = MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch
                    v700 = 0
                    SpawnWithTipJar.BackgroundColor3 = Color3.new(0, 1, v700)
                    SpawnWithTipJar_1 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch
                    v700 = 0
                    v701 = 0
                    SpawnWithTipJar_1.Position = UDim2.new(0.5, 0, v700, v701)
                    SpawnWithTipJar_2 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch.UIStroke
                    v700 = 0
                    SpawnWithTipJar_2.Color = Color3.new(0, 1, v700)
                else
                    SpawnWithTipJar_3 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch
                    v700 = 0.180392
                    SpawnWithTipJar_3.BackgroundColor3 = Color3.new(0.839216, 0.180392, v700)
                    SpawnWithTipJar_4 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch
                    v700 = 0
                    v701 = 0
                    SpawnWithTipJar_4.Position = UDim2.new(0, 0, v700, v701)
                    SpawnWithTipJar_5 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch.UIStroke
                    v700 = 0.0156863
                    SpawnWithTipJar_5.Color = Color3.new(1, 0, v700)
                end
            end

            Time_1 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Time
            t_115 = { Morning = 8, Sunset = 18, Night = 4 }

            for key_52, _ in pairs(t_115) do
                Time_1[key_52].MouseButton1Click:Connect(function() -- line: 3497
                    -- upvalues:
                    --  [1] val_24 (copy)
                    --  [2] key_38 (copy)

                    game.Lighting.ClockTime = val_24
                    require(game.ReplicatedStorage:WaitForChild("ClientSettingsStore")).Set(
                        "Time",
                        key_38
                    )
                end)
            end

            function v696() -- line: 3502
                -- upvalues:
                --  [1] t_115 (copy)

                local v777 = require(game.ReplicatedStorage:WaitForChild("ClientSettingsStore")).Get(
                    "Time",
                    nil
                )

                if v777 and t_115[v777] then
                    task.wait(3)
                    game.Lighting.ClockTime = t_115[v777]
                end
            end

            task.spawn(v696)
            Value_9 = LocalPlayer_2.DataFolder.Information:WaitForChild("Color").Value

            if Value_9 then
                v698 = game.Lighting.ColorCorrection
                v698.Enabled = true
                v699 = game.Lighting.ColorCorrection
                v699.Saturation = 1
                Crew_21 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ColorCorrection.SwitchFrame.Switch
                v700 = 0
                v701 = 1
                Crew_21.BackgroundColor3 = Color3.new(v700, v701, 0)
                Crew_22 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ColorCorrection.SwitchFrame.Switch.UIStroke
                v700 = 0
                v701 = 1
                Crew_22.Color = Color3.new(v700, v701, 0.0313725)
                Crew_23 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ColorCorrection.SwitchFrame.Switch
                v700 = 0.5
                v701 = 0
                Crew_23.Position = UDim2.new(v700, v701, 0, 0)
            end

            OnClientEvent_1 = MainGameEvent.OnClientEvent

            function v700(arg109, arg110) -- line: 3523
                if arg109 == "LoadColor" and arg110 then
                    game.Lighting.ColorCorrection.Enabled = true
                    game.Lighting.ColorCorrection.Saturation = 1
                end
            end

            OnClientEvent_1:Connect(v700)
            Crew_24 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ColorCorrection.SwitchFrame.TextButton.Activated

            function v700() -- line: 3530
                -- upvalues:
                --  [1] Value_9 (ref)
                --  [2] MainGameEvent (copy)
                --  [3] TweenService (copy)
                --  [4] MainScreenGui (copy)

                Value_9 = not Value_9
                MainGameEvent:FireServer("ChangeSettings", "Color", Value_9)

                if Value_9 then
                    game.Lighting.ColorCorrection.Enabled = true
                    game.Lighting.ColorCorrection.Saturation = 1
                    TweenService:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ColorCorrection.SwitchFrame.Switch,
                        TweenInfo.new(0.5),
                        { BackgroundColor3 = Color3.new(0, 1, 0) }
                    ):Play()
                    TweenService:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ColorCorrection.SwitchFrame.Switch.UIStroke,
                        TweenInfo.new(0.5),
                        { Color = Color3.new(0, 1, 0.0313725) }
                    ):Play()
                    TweenService:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ColorCorrection.SwitchFrame.Switch,
                        TweenInfo.new(0.5),
                        { Position = UDim2.new(0.5, 0, 0, 0) }
                    ):Play()

                    return
                end

                game.Lighting.ColorCorrection.Enabled = true
                game.Lighting.ColorCorrection.Saturation = 0.1
                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ColorCorrection.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
                ):Play()
                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ColorCorrection.SwitchFrame.Switch.UIStroke,
                    TweenInfo.new(0.5),
                    { Color = Color3.new(1, 0, 0.0156863) }
                ):Play()
                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ColorCorrection.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { Position = UDim2.new(0, 0, 0, 0) }
                ):Play()
            end

            Crew_24:Connect(v700)
            v708 = false
            local Switch_68 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.FPSBoost.SwitchFrame.Switch
            v700 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.FPSBoost.SwitchFrame.TextButton.MouseButton1Click
            v700:Connect(function() -- line: 3567
                -- upvalues:
                --  [1] v708 (ref)
                --  [2] Switch_68 (copy)

                if v708 then
                    return
                end

                v708 = true
                _G.Reduce_Lag = not _G.Reduce_Lag
                require(game.ReplicatedStorage:WaitForChild("ClientSettingsStore")).Set(
                    "FPSBoost",
                    if _G.Reduce_Lag ~= true then false else true
                )

                if _G.Reduce_Lag then
                    game.Lighting.GlobalShadows = false
                    game.Lighting.FogEnd = 9999999827968
                    Switch_68.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
                    Switch_68.Position = UDim2.new(0.5, 0, 0, 0)
                    Switch_68.UIStroke.Color = Color3.new(0, 1, 0)
                else
                    game.Lighting.GlobalShadows = true
                    game.Lighting.FogEnd = 500
                    Switch_68.BackgroundColor3 = Color3.fromRGB(214, 46, 46)
                    Switch_68.Position = UDim2.new(0, 0, 0, 0)
                    Switch_68.UIStroke.Color = Color3.new(1, 0, 0.0156863)
                end

                wait(0.2)
                v708 = false
            end)
            v700 = task.spawn

            function v701() -- line: 3593
                -- upvalues:
                --  [1] Switch_68 (copy)

                if
                    require(game.ReplicatedStorage:WaitForChild("ClientSettingsStore")).Get(
                        "FPSBoost",
                        false
                    ) == true
                    and not _G.Reduce_Lag
                then
                    task.wait(1)
                    _G.Reduce_Lag = true
                    game.Lighting.GlobalShadows = false
                    game.Lighting.FogEnd = 9999999827968
                    local v789 = Switch_68
                    v789.BackgroundColor3 = Color3.new(0, 1, 0)
                    v789.Position = UDim2.new(0.5, 0, 0, 0)
                    v789.UIStroke.Color = Color3.new(0, 1, 0)
                end
            end

            v700(v701)
            v700 = false
            v701 = {}
            local Shaders_1 = LocalPlayer_2.DataFolder.Information:WaitForChild("Shaders")
            local LowGFX_1 = LocalPlayer_2.DataFolder.Information:WaitForChild("LowGFX")
            v700 = Shaders_1.Value
            _G.ShadersEnabled = v700
            local t_139 = {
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
            local _

            _ = function() --[[ isLowGFXEnabled ]] -- line: 3629
                -- upvalues:
                --  [1] LowGFX_1 (copy)

                return _G.Reduce_Lag == true or LowGFX_1.Value == true
            end

            if
                (if _G.Reduce_Lag ~= true then if LowGFX_1.Value ~= true then false else true else true)
                and v700
            then
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                    0,
                    1,
                    0
                )
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.UIStroke.Color = Color3.new(
                    0,
                    1,
                    0.0313725
                )
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.Position = UDim2.new(
                    0.5,
                    0,
                    0,
                    0
                )

                for _, val_37 in pairs(Lighting:GetChildren()) do
                    if val_37.Name == "ShaderEffect" then
                        val_37:Destroy()
                    end
                end

                v701 = {}
                Lighting.Brightness = t_139.Brightness
                Lighting.GlobalShadows = t_139.GlobalShadows
                Lighting.OutdoorAmbient = t_139.OutdoorAmbient
                Lighting.EnvironmentDiffuseScale = t_139.EnvironmentDiffuseScale
                Lighting.EnvironmentSpecularScale = t_139.EnvironmentSpecularScale
                Lighting.ShadowSoftness = t_139.ShadowSoftness
                Lighting.Ambient = t_139.Ambient
                Lighting.ClockTime = t_139.ClockTime
                Lighting.GeographicLatitude = t_139.GeographicLatitude
                Lighting.FogColor = t_139.FogColor
                Lighting.FogEnd = t_139.FogEnd
                Lighting.FogStart = t_139.FogStart
                ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")
                ColorCorrectionEffect.Name = "ShaderEffect"
                ColorCorrectionEffect.Brightness = 0.02
                ColorCorrectionEffect.Contrast = 0.15
                ColorCorrectionEffect.Saturation = 0.2
                ColorCorrectionEffect.TintColor = Color3.new(1, 0.98, 0.95)
                ColorCorrectionEffect.Parent = Lighting
                BloomEffect = Instance.new("BloomEffect")
                BloomEffect.Name = "ShaderEffect"
                BloomEffect.Intensity = 0.15
                BloomEffect.Size = 24
                BloomEffect.Threshold = 0.8
                BloomEffect.Parent = Lighting
                Atmosphere = Instance.new("Atmosphere")
                Atmosphere.Name = "ShaderEffect"
                Atmosphere.Density = 0.15
                Atmosphere.Offset = 0.3
                Atmosphere.Color = Color3.new(0.8, 0.85, 1)
                Atmosphere.Decay = Color3.new(0.5, 0.5, 0.5)
                Atmosphere.Glare = 0.2
                Atmosphere.Haze = 0.1
                Atmosphere.Parent = Lighting

                function ShaderApplyIDK(u3: userdata) -- line: 3685
                    -- upvalues:
                    --  [1] v701 (ref)

                    if not u3 then
                        return
                    end

                    for _, val_38 in pairs(u3:GetDescendants()) do
                        if val_38:IsA("BasePart") and val_38.Transparency < 0.5 then
                            if not val_38:GetAttribute("OriginalMaterial") then
                                val_38:SetAttribute("OriginalMaterial", val_38.Material.Name)
                            end

                            if not val_38:GetAttribute("OriginalReflectance") then
                                val_38:SetAttribute("OriginalReflectance", val_38.Reflectance)
                            end

                            local Name_9 = val_38.Material.Name

                            if Name_9 == "Wood" or Name_9 == "WoodPlanks" then
                                val_38.Material = Enum.Material.Wood
                                val_38.Reflectance = math.min(val_38.Reflectance + 0.05, 0.2)
                            elseif Name_9 == "Metal" or Name_9 == "SmoothMetal" then
                                val_38.Material = Enum.Material.Metal
                                val_38.Reflectance = math.min(val_38.Reflectance + 0.15, 0.4)
                            elseif Name_9 == "Glass" then
                                val_38.Material = Enum.Material.Glass
                                val_38.Transparency = math.min(val_38.Transparency + 0.1, 0.7)
                                val_38.Reflectance = math.min(val_38.Reflectance + 0.2, 0.5)
                            elseif Name_9 == "Concrete" then
                                val_38.Material = Enum.Material.Concrete
                                val_38.Reflectance = math.min(val_38.Reflectance + 0.03, 0.1)
                            elseif Name_9 == "Plastic" or Name_9 == "SmoothPlastic" then
                                val_38.Material = Enum.Material.Plastic
                                val_38.Reflectance = math.min(val_38.Reflectance + 0.1, 0.3)
                            elseif Name_9 == "Marble" or Name_9 == "Stone" then
                                val_38.Material = Enum.Material.Slate
                                val_38.Reflectance = math.min(val_38.Reflectance + 0.05, 0.15)
                            else
                                val_38.Material = Enum.Material.SmoothPlastic
                                val_38.Reflectance = math.min(val_38.Reflectance + 0.1, 0.25)
                            end

                            table.insert(v701, val_38)
                        end
                    end
                end

                local MAP_2 = workspace:FindFirstChild("MAP")

                if MAP_2 then
                    ShaderApplyIDK(MAP_2:FindFirstChild("Map"))
                    ShaderApplyIDK(MAP_2:FindFirstChild("Indestructible"))
                end
            else
                ShaderApplyIDK = _G.Reduce_Lag == true or LowGFX_1.Value == true

                if not ShaderApplyIDK and v700 then
                    v700 = false
                    _G.ShadersEnabled = false
                    MainGameEvent:FireServer("ChangeSettings", "Shaders", false)
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0.839216,
                        0.180392,
                        0.180392
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.UIStroke.Color = Color3.new(
                        1,
                        0,
                        0.0156863
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.Position = UDim2.new(
                        0,
                        0,
                        0,
                        0
                    )
                end
            end

            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.TextButton.Activated:Connect(
                function() -- line: 3743
                    -- upvalues:
                    --  [1] LowGFX_1 (copy)
                    --  [2] v700 (ref)
                    --  [3] MainGameEvent (copy)
                    --  [4] TweenService (copy)
                    --  [5] MainScreenGui (copy)
                    --  [6] Lighting (copy)
                    --  [7] v701 (ref)
                    --  [8] t_139 (copy)

                    if not (_G.Reduce_Lag == true or LowGFX_1.Value == true) and not v700 then
                        _G.Notification("Shaders can only be enabled when LowGFX mode is on")

                        return
                    end

                    v700 = not v700
                    _G.ShadersEnabled = v700
                    MainGameEvent:FireServer("ChangeSettings", "Shaders", v700)

                    if v700 then
                        TweenService:Create(
                            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch,
                            TweenInfo.new(0.5),
                            { BackgroundColor3 = Color3.new(0, 1, 0) }
                        ):Play()
                        TweenService:Create(
                            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.UIStroke,
                            TweenInfo.new(0.5),
                            { Color = Color3.new(0, 1, 0.0313725) }
                        ):Play()
                        TweenService:Create(
                            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch,
                            TweenInfo.new(0.5),
                            { Position = UDim2.new(0.5, 0, 0, 0) }
                        ):Play()

                        for _, val_39 in pairs(Lighting:GetChildren()) do
                            if val_39.Name == "ShaderEffect" then
                                val_39:Destroy()
                            end
                        end

                        v701 = {}
                        Lighting.Brightness = t_139.Brightness
                        Lighting.GlobalShadows = t_139.GlobalShadows
                        Lighting.OutdoorAmbient = t_139.OutdoorAmbient
                        Lighting.EnvironmentDiffuseScale = t_139.EnvironmentDiffuseScale
                        Lighting.EnvironmentSpecularScale = t_139.EnvironmentSpecularScale
                        Lighting.ShadowSoftness = t_139.ShadowSoftness
                        Lighting.Ambient = t_139.Ambient
                        Lighting.ClockTime = t_139.ClockTime
                        Lighting.GeographicLatitude = t_139.GeographicLatitude
                        Lighting.FogColor = t_139.FogColor
                        Lighting.FogEnd = t_139.FogEnd
                        Lighting.FogStart = t_139.FogStart
                        local ColorCorrectionEffect_2 = Instance.new("ColorCorrectionEffect")
                        ColorCorrectionEffect_2.Name = "ShaderEffect"
                        ColorCorrectionEffect_2.Brightness = 0.02
                        ColorCorrectionEffect_2.Contrast = 0.15
                        ColorCorrectionEffect_2.Saturation = 0.2
                        ColorCorrectionEffect_2.TintColor = Color3.new(1, 0.98, 0.95)
                        ColorCorrectionEffect_2.Parent = Lighting
                        local BloomEffect_2 = Instance.new("BloomEffect")
                        BloomEffect_2.Name = "ShaderEffect"
                        BloomEffect_2.Intensity = 0.15
                        BloomEffect_2.Size = 24
                        BloomEffect_2.Threshold = 0.8
                        BloomEffect_2.Parent = Lighting
                        local Atmosphere_2 = Instance.new("Atmosphere")
                        Atmosphere_2.Name = "ShaderEffect"
                        Atmosphere_2.Density = 0.15
                        Atmosphere_2.Offset = 0.3
                        Atmosphere_2.Color = Color3.new(0.8, 0.85, 1)
                        Atmosphere_2.Decay = Color3.new(0.5, 0.5, 0.5)
                        Atmosphere_2.Glare = 0.2
                        Atmosphere_2.Haze = 0.1
                        Atmosphere_2.Parent = Lighting

                        local function ShaderApplyIDK_2(u4: userdata) --[[ ShaderApplyIDK ]] -- line: 3812
                            -- upvalues:
                            --  [1] v701 (ref)

                            if not u4 then
                                return
                            end

                            for _, val_40 in pairs(u4:GetDescendants()) do
                                if val_40:IsA("BasePart") and val_40.Transparency < 0.5 then
                                    if not val_40:GetAttribute("OriginalMaterial") then
                                        val_40:SetAttribute(
                                            "OriginalMaterial",
                                            val_40.Material.Name
                                        )
                                    end

                                    if not val_40:GetAttribute("OriginalReflectance") then
                                        val_40:SetAttribute(
                                            "OriginalReflectance",
                                            val_40.Reflectance
                                        )
                                    end

                                    local Name_10 = val_40.Material.Name

                                    if Name_10 == "Wood" or Name_10 == "WoodPlanks" then
                                        val_40.Material = Enum.Material.Wood
                                        val_40.Reflectance = math.min(
                                            val_40.Reflectance + 0.05,
                                            0.2
                                        )
                                    elseif Name_10 == "Metal" or Name_10 == "SmoothMetal" then
                                        val_40.Material = Enum.Material.Metal
                                        val_40.Reflectance = math.min(
                                            val_40.Reflectance + 0.15,
                                            0.4
                                        )
                                    elseif Name_10 == "Glass" then
                                        val_40.Material = Enum.Material.Glass
                                        val_40.Transparency = math.min(
                                            val_40.Transparency + 0.1,
                                            0.7
                                        )
                                        val_40.Reflectance = math.min(val_40.Reflectance + 0.2, 0.5)
                                    elseif Name_10 == "Concrete" then
                                        val_40.Material = Enum.Material.Concrete
                                        val_40.Reflectance = math.min(
                                            val_40.Reflectance + 0.03,
                                            0.1
                                        )
                                    elseif Name_10 == "Plastic" or Name_10 == "SmoothPlastic" then
                                        val_40.Material = Enum.Material.Plastic
                                        val_40.Reflectance = math.min(val_40.Reflectance + 0.1, 0.3)
                                    elseif Name_10 == "Marble" or Name_10 == "Stone" then
                                        val_40.Material = Enum.Material.Slate
                                        val_40.Reflectance = math.min(
                                            val_40.Reflectance + 0.05,
                                            0.15
                                        )
                                    else
                                        val_40.Material = Enum.Material.SmoothPlastic
                                        val_40.Reflectance = math.min(
                                            val_40.Reflectance + 0.1,
                                            0.25
                                        )
                                    end

                                    table.insert(v701, val_40)
                                end
                            end
                        end

                        local MAP_3 = workspace:FindFirstChild("MAP")

                        if MAP_3 then
                            ShaderApplyIDK_2(MAP_3:FindFirstChild("Map"))
                            ShaderApplyIDK_2(MAP_3:FindFirstChild("Indestructible"))

                            return
                        end
                    else
                        TweenService:Create(
                            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch,
                            TweenInfo.new(0.5),
                            { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
                        ):Play()
                        TweenService:Create(
                            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.UIStroke,
                            TweenInfo.new(0.5),
                            { Color = Color3.new(1, 0, 0.0156863) }
                        ):Play()
                        TweenService:Create(
                            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch,
                            TweenInfo.new(0.5),
                            { Position = UDim2.new(0, 0, 0, 0) }
                        ):Play()

                        for _, val_41 in pairs(Lighting:GetChildren()) do
                            if val_41.Name == "ShaderEffect" then
                                val_41:Destroy()
                            end
                        end

                        for _, val_42 in pairs(v701) do
                            if val_42 and val_42.Parent then
                                local OriginalMaterial_1 = val_42:GetAttribute("OriginalMaterial")

                                if OriginalMaterial_1 then
                                    local Success_4, Result_4 = pcall(function() -- line: 3880
                                        -- upvalues:
                                        --  [1] OriginalMaterial_1 (copy)

                                        return Enum.Material[OriginalMaterial_1]
                                    end)

                                    if Success_4 then
                                        val_42.Material = Result_4
                                    end
                                end

                                local OriginalReflectance_1 = val_42:GetAttribute(
                                    "OriginalReflectance"
                                )

                                if OriginalReflectance_1 then
                                    val_42.Reflectance = OriginalReflectance_1
                                else
                                    val_42.Reflectance = math.max(val_42.Reflectance - 0.1, 0)
                                end
                            end
                        end

                        v701 = {}
                        Lighting.Brightness = t_139.Brightness
                        Lighting.GlobalShadows = t_139.GlobalShadows
                        Lighting.OutdoorAmbient = t_139.OutdoorAmbient
                        Lighting.EnvironmentDiffuseScale = t_139.EnvironmentDiffuseScale
                        Lighting.EnvironmentSpecularScale = t_139.EnvironmentSpecularScale
                        Lighting.ShadowSoftness = t_139.ShadowSoftness
                        Lighting.Ambient = t_139.Ambient
                        Lighting.ClockTime = t_139.ClockTime
                        Lighting.GeographicLatitude = t_139.GeographicLatitude
                        Lighting.FogColor = t_139.FogColor
                        Lighting.FogEnd = t_139.FogEnd
                        Lighting.FogStart = t_139.FogStart
                    end
                end
            )
            local Report_2 = MainScreenGui.Report
            local ReportFrame_1 = Report_2.ReportFrame
            local ScrollingFrame_6 = ReportFrame_1.ScrollingFrame
            local Template_6 = ScrollingFrame_6.Template
            local SelectReport_1 = Report_2.SelectReport
            local SelectedPlr_1 = SelectReport_1.SelectedPlr
            local ReportSent_1 = Report_2.ReportSent
            v730 = nil
            local SearchBar_1 = ReportFrame_1.SearchBar

            local function refreshReportList_1() --[[ refreshReportList ]] -- line: 3923
                -- upvalues:
                --  [1] ScrollingFrame_6 (copy)
                --  [2] SearchBar_1 (copy)
                --  [3] LocalPlayer (copy)
                --  [4] Template_6 (copy)
                --  [5] SelectedPlr_1 (copy)
                --  [6] v730 (ref)
                --  [7] ReportFrame_1 (copy)
                --  [8] SelectReport_1 (copy)

                for _, child_15 in ipairs(ScrollingFrame_6:GetChildren()) do
                    if child_15:IsA("Frame") and child_15.Name ~= "Template" then
                        child_15:Destroy()
                    end
                end

                local players_1 = game.Players:GetPlayers()
                table.sort(players_1, function(arg111, arg112) -- line: 3930
                    return arg111.Name:lower() < arg112.Name:lower() and true
                end)
                local v807 = SearchBar_1.Text:lower()

                for _, val_43 in ipairs(players_1) do
                    if val_43 ~= LocalPlayer then
                        if val_43.DisplayName:lower():find(v807) or val_43.Name:lower():find(v807) then
                            local v810 = Template_6:Clone()
                            v810.Name = val_43.Name
                            v810.UserID.Text = tostring(val_43.UserId)
                            v810.PlayerName.Text = val_43.DisplayName .. " (@" .. val_43.Name .. ")"
                            v810.PlayerAvatar.Image = "rbxthumb://type=AvatarHeadShot&id=" .. val_43.UserId .. "&w=150&h=150"
                            v810.Visible = true
                            v810.Parent = ScrollingFrame_6
                            v810.Report.MouseButton1Click:Connect(function() -- line: 3948
                                -- upvalues:
                                --  [1] SelectedPlr_1 (ref)
                                --  [2] val_43 (copy)
                                --  [3] v730 (ref)
                                --  [4] ReportFrame_1 (ref)
                                --  [5] SelectReport_1 (ref)

                                SelectedPlr_1.Visible = true
                                SelectedPlr_1.UserID.Text = tostring(val_43.UserId)
                                SelectedPlr_1.PlayerName.Text = val_43.DisplayName .. " (@" .. val_43.Name .. ")"
                                SelectedPlr_1.AvatarIcon.Image = "rbxthumb://type=AvatarHeadShot&id=" .. val_43.UserId .. "&w=150&h=150"
                                v730 = val_43
                                ReportFrame_1.Visible = false
                                SelectReport_1.Visible = true
                            end)
                        end
                    end
                end
            end

            function v743() -- line: 3963
                -- upvalues:
                --  [1] MainScreenGui (copy)

                MainScreenGui.ServerVCJoin.Visible = not MainScreenGui.ServerVCJoin.Visible
            end

            local Report_3 = MainScreenGui.Crew.BottomLeft.Frame.Report
            MainScreenGui.Crew.BottomLeft.Frame.VC.MouseButton1Click:Connect(v743)

            function v743() -- line: 3966
                -- upvalues:
                --  [1] MainScreenGui (copy)

                MainScreenGui.ServerVCJoin.Visible = false
            end

            MainScreenGui.ServerVCJoin.Close.MouseButton1Click:Connect(v743)
            local propertyChangedSignal = SearchBar_1:GetPropertyChangedSignal("Text")

            function v743() -- line: 3969
                -- upvalues:
                --  [1] refreshReportList_1 (copy)

                refreshReportList_1()
            end

            propertyChangedSignal:Connect(v743)

            local function submitPlayerReport_1(arg113) --[[ submitPlayerReport ]] -- line: 3972
                -- upvalues:
                --  [1] v730 (ref)
                --  [2] MainGameEvent (copy)
                --  [3] SelectedPlr_1 (copy)
                --  [4] SelectReport_1 (copy)
                --  [5] ReportFrame_1 (copy)
                --  [6] ReportSent_1 (copy)
                --  [7] TweenService (copy)
                --  [8] refreshReportList_1 (copy)

                local v811 = v730

                if v811 then
                    MainGameEvent:FireServer("REPORT_PLAYER", v811, arg113)
                    v730 = nil
                    SelectedPlr_1.Visible = false
                    SelectReport_1.Visible = false
                    ReportFrame_1.Visible = false
                    ReportSent_1.Visible = true
                    task.wait(2)
                    local tweenInfo_109 = TweenInfo.new(
                        0.5,
                        Enum.EasingStyle.Quad,
                        Enum.EasingDirection.Out
                    )
                    local v813 = TweenService:Create(
                        ReportSent_1,
                        tweenInfo_109,
                        { Position = UDim2.new(3.394, 0, -0.322, 0) }
                    )
                    v813:Play()
                    v813.Completed:Connect(function() -- line: 3988
                        -- upvalues:
                        --  [1] ReportSent_1 (ref)
                        --  [2] ReportFrame_1 (ref)
                        --  [3] refreshReportList_1 (ref)

                        ReportSent_1.Visible = false
                        ReportSent_1.Position = UDim2.new(0.224, 0, -0.375, 0)
                        ReportFrame_1.Visible = true
                        refreshReportList_1()
                    end)
                end
            end

            Report_3.MouseButton1Click:Connect(function() -- line: 3996
                local ReportSystem_1 = game:GetService("Players").LocalPlayer:WaitForChild(
                    "PlayerGui"
                ):FindFirstChild("ReportSystem")

                if ReportSystem_1 and ReportSystem_1:FindFirstChild("Main") then
                    ReportSystem_1.Main.Visible = not ReportSystem_1.Main.Visible
                end
            end)
            ReportFrame_1.Parent.CloseButton.MouseButton1Click:Connect(function() -- line: 4005
                -- upvalues:
                --  [1] Report_2 (copy)
                --  [2] ReportFrame_1 (copy)
                --  [3] SelectReport_1 (copy)
                --  [4] ReportSent_1 (copy)
                --  [5] ScrollingFrame_6 (copy)

                Report_2.Visible = false
                ReportFrame_1.Visible = false
                SelectReport_1.Visible = false
                ReportSent_1.Visible = false

                for _, child_16 in ipairs(ScrollingFrame_6:GetChildren()) do
                    if child_16:IsA("Frame") and child_16.Name ~= "Template" then
                        child_16:Destroy()
                    end
                end
            end)
            wait(5)
            ScrollingFrame_5 = SelectReport_1.ScrollingFrame
            ScrollingFrame_5.AimManipulation.ImageButton.MouseButton1Click:Connect(function() -- line: 4019
                -- upvalues:
                --  [1] submitPlayerReport_1 (copy)

                submitPlayerReport_1("AimManipulation")
            end)
            ScrollingFrame_5.Teleport.ImageButton.MouseButton1Click:Connect(function() -- line: 4022
                -- upvalues:
                --  [1] submitPlayerReport_1 (copy)

                submitPlayerReport_1("Teleport")
            end)
            ScrollingFrame_5.Flying.ImageButton.MouseButton1Click:Connect(function() -- line: 4025
                -- upvalues:
                --  [1] submitPlayerReport_1 (copy)

                submitPlayerReport_1("Flying")
            end)
            local Other_1 = ScrollingFrame_5.Other
            v743 = Other_1.ImageButton.MouseButton1Click
            v743:Connect(function() -- line: 4029
                -- upvalues:
                --  [1] Other_1 (copy)
                --  [2] submitPlayerReport_1 (copy)

                local Text_4 = Other_1.NOTE.Text

                if Text_4 and Text_4 ~= "" then
                    submitPlayerReport_1(Text_4)
                    Other_1.NOTE.Text = ""
                end
            end)
            v743 = SelectReport_1:GetPropertyChangedSignal("Visible")
            v743:Connect(function() -- line: 4036
                -- upvalues:
                --  [1] SelectReport_1 (copy)
                --  [2] Other_1 (copy)

                if not SelectReport_1.Visible then
                    Other_1.NOTE.Text = ""
                end
            end)

            while true do
                v743 = _G.Reduce_Lag

                if v743 == false then
                    wait(1)
                    continue
                end

                wait(60)
            end
        end
    end
end
