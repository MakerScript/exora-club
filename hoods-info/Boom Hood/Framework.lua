-- Script Path: game:GetService("Players").bearcomradio2.PlayerGui.Framework
-- Took 2.39s to decompile.
-- Executor: Madium (2.0.0)

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
game:GetService("RunService")
game:GetService("UserInputService")
local _ = Players.LocalPlayer
ReplicatedStorage:WaitForChild("MainEvent")

local function getGamepassIds(arg1) -- line: 8
    local t = {}
    local GamepassID = arg1:FindFirstChild("GamepassID")

    if GamepassID and GamepassID:IsA("ValueBase") and tonumber(GamepassID.Value) then
        table.insert(t, (tonumber(GamepassID.Value)))
    end

    local GamepassIDs = arg1:FindFirstChild("GamepassIDs")

    if GamepassIDs then
        local children = GamepassIDs:GetChildren()
        table.sort(children, function(arg2, arg3) -- line: 15
            return arg2.Name < arg3.Name
        end)

        for _, val in ipairs(children) do
            if val:IsA("ValueBase") and tonumber(val.Value) then
                table.insert(t, (tonumber(val.Value)))
            end
        end
    end

    return t
end

local Players_1 = game:GetService("Players")
local LocalPlayer_1 = Players_1.LocalPlayer
task.spawn(function() -- line: 27
    -- upvalues:
    --  [1] LocalPlayer_1 (copy)

    local MainEvent_1 = game:GetService("ReplicatedStorage"):WaitForChild("MainEvent", 30)

    if not MainEvent_1 then
        return
    end

    local mouse = LocalPlayer_1:GetMouse()

    while true do
        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            local v3 = nil
            pcall(function() -- line: 37
                -- upvalues:
                --  [1] v3 (ref)
                --  [2] mouse (copy)

                local v4 = mouse.Hit and mouse.Hit.Position
                v3 = v4
            end)
            pcall(function() -- line: 40
                -- upvalues:
                --  [1] MainEvent_1 (copy)
                --  [2] v3 (ref)
                --  [3] CurrentCamera (copy)

                MainEvent_1:FireServer(
                    "UpdateMousePos",
                    v3,
                    CurrentCamera.CFrame,
                    CurrentCamera.FieldOfView
                )
            end)
            task.wait(0.05)
            continue
        end

        task.wait(0.35)
    end
end)
local v5 = LocalPlayer_1.Character or LocalPlayer_1.CharacterAdded:Wait()
local Humanoid = v5:WaitForChild("Humanoid")
local Lighting = game:GetService("Lighting")
game:GetService("ContextActionService")
local MarketplaceService = game:GetService("MarketplaceService")
game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
script.Parent:WaitForChild("MainScreenGui").Enabled = false

if script.Parent:FindFirstChild("TopbarPlus") then
    script.Parent:FindFirstChild("TopbarPlus").Enabled = false
end

spawn(function() -- line: 61
    game.Workspace.Terrain:Clear()

    for _, descendant in pairs(game.Workspace.Ignored.Animations:GetDescendants()) do
        descendant:Destroy()
    end

    for _, descendant_1 in pairs(game.Workspace.Ignored.Debris:GetDescendants()) do
        descendant_1:Destroy()
    end

    for _, child in pairs(script.Parent:GetChildren()) do
        if child.Name == "ren" then
            child:Destroy()
        end
    end
end)
local MainModule_m = require(game:GetService("ReplicatedStorage").MainModule)
local Config_m = require(game.ReplicatedStorage.Config)
LocalPlayer_1:WaitForChild("DataFolder", 20)
local CurrentCamera_1 = workspace.CurrentCamera
local mouse_1 = LocalPlayer_1:GetMouse()
local RunService_1 = game:GetService("RunService")
local BodyEffects = v5:WaitForChild("BodyEffects")
local UserInputService_1 = game:GetService("UserInputService")
game:GetService("GamePassService")
local MarketplaceService_1 = game:GetService("MarketplaceService")
local t_1 = {}
local t_2 = {}
local MainEvent_2 = game:GetService("ReplicatedStorage"):WaitForChild("MainEvent")
local StarterGui_1 = game:GetService("StarterGui")
local MainScreenGui = LocalPlayer_1.PlayerGui.MainScreenGui
local ContextActionService_1 = game:GetService("ContextActionService")
v5:WaitForChild("Humanoid", math.huge)
v5:WaitForChild("FULLY_LOADED_CHAR", math.huge)
local animationTrack = v5.Humanoid:LoadAnimation(
    game:GetService("ReplicatedStorage").ClientAnimations.SmallGunAim
)
local animationTrack_1 = v5.Humanoid:LoadAnimation(
    game:GetService("ReplicatedStorage").ClientAnimations.SmallGunAimShot
)
local animationTrack_2 = v5.Humanoid:LoadAnimation(
    game:GetService("ReplicatedStorage").ClientAnimations.SmallGunShot
)
local animationTrack_3 = v5.Humanoid:LoadAnimation(
    game:GetService("ReplicatedStorage").ClientAnimations.Stomp
)
local animationTrack_4 = v5.Humanoid:LoadAnimation(
    game:GetService("ReplicatedStorage").ClientAnimations.Crouching
)
local TweenService = game:GetService("TweenService")
local WeaponSkinsGUI = MainScreenGui:WaitForChild("WeaponSkinsGUI")
local ReplicatedStorage_1 = game:GetService("ReplicatedStorage")
require(game.ReplicatedStorage.Modules.Xeno)
local CameraShaker_m = require(game.ReplicatedStorage.Modules.CameraShaker)
require(game.ReplicatedStorage.Modules.CameraEffects)
local SkinsModule_m = require(game.ReplicatedStorage.SkinsModule)
local t_3 = {}
local t_4 = {}
local v10 = true
local Loadout = MainScreenGui.Loadout
local LoadoutConfig = MainScreenGui.LoadoutConfig
MainScreenGui.Enabled = true
do
    local ClickWow = script.ClickWow
    _G.HitMarkers = true

    if script.Parent:FindFirstChild("TopbarPlus") then
        script.Parent:FindFirstChild("TopbarPlus").Enabled = true
    end

    if _G.GUN_COMBAT_TOGGLE == nil then
        _G.GUN_COMBAT_TOGGLE = false
    end

    CurrentCamera_1.CameraType = Enum.CameraType.Custom
    spawn(function() -- line: 123
        -- upvalues:
        --  [1] v5 (copy)
        --  [2] CurrentCamera_1 (copy)

        repeat
            wait()
        until v5:WaitForChild("Humanoid")

        CurrentCamera_1.CameraSubject = v5.Humanoid
    end)

    function changefunc() -- line: 132
        local t_5 = { functions = {} }

        function t_5.connect(_, arg5) -- line: 136
            -- upvalues:
            --  [1] t_5 (copy)

            table.insert(t_5.functions, arg5)
        end

        local Time = nil

        function t_5.updatechanges(_, arg7) -- line: 140
            -- upvalues:
            --  [1] t_5 (copy)
            --  [2] Time (ref)

            local v16
            local v12, v13, v14 = pairs(t_5.functions)

            while true do
                local v15
                v15, v16 = v12(v13, v14)

                if not v15 then
                    break
                end

                v14 = v15
                spawn(function() -- line: 150
                    -- upvalues:
                    --  [1] v16 (copy)
                    --  [2] arg7 (copy)
                    --  [3] Time (ref)

                    v16(arg7.Press, arg7.Time, Time)
                end)
            end

            Time = arg7.Time
        end

        return t_5
    end

    setmetatable(t_1, {
        __index = function(_, arg9) --[[ __index ]] -- line: 159
            -- upvalues:
            --  [1] t_1 (copy)

            if getmetatable(t_1)[arg9] == nil then
                t_1[arg9] = {}
            end

            return getmetatable(t_1)[arg9]
        end,
        __newindex = function(_, arg11, arg12) --[[ __newindex ]] -- line: 165
            -- upvalues:
            --  [1] t_1 (copy)

            if getmetatable(t_1)[arg11] == nil then
                getmetatable(t_1)[arg11] = { val = arg12, changed = changefunc() }

                return
            end

            getmetatable(t_1)[arg11].val = arg12
            getmetatable(t_1)[arg11].changed:updatechanges(arg12)
        end
    })
    UserInputService_1.InputBegan:Connect(function(_, arg14) -- line: 178
        -- upvalues:
        --  [1] v5 (copy)
        --  [2] UserInputService_1 (copy)
        --  [3] ReplicatedStorage_1 (copy)

        if arg14 then
            return
        end

        if
            v5:GetAttribute("Spitting") ~= true
            and UserInputService_1:IsKeyDown(Enum.KeyCode.LeftControl)
            and UserInputService_1:IsKeyDown(Enum.KeyCode.E)
        then
            ReplicatedStorage_1.Remotes.Spit:FireServer()
        end
    end)

    for _, descendant_2 in ipairs(MainScreenGui:GetDescendants()) do
        if descendant_2:IsA("TextButton") then
            descendant_2.MouseButton1Click:Connect(function() -- line: 186
                -- upvalues:
                --  [1] ClickWow (copy)

                ClickWow:Play()
            end)
        end
    end
end
UserInputService_1.InputBegan:connect(function(input: InputObject, gameProcessedEvent: boolean) -- line: 191
    -- upvalues:
    --  [1] t_1 (copy)

    if not gameProcessedEvent then
        if
            input.UserInputType ~= Enum.UserInputType.Keyboard
            and input.UserInputType ~= Enum.UserInputType.Gamepad1
        then
            if input.UserInputType == Enum.UserInputType.MouseButton2 then
                t_1[Enum.UserInputType.MouseButton2.Name] = { Press = true, Time = tick() }
            end

            return
        end
    else
        return
    end

    t_1[input.KeyCode.Name] = { Press = true, Time = tick() }
end)
UserInputService_1.InputEnded:connect(function(input_1: InputObject, gameProcessedEvent_1: boolean) -- line: 215
    -- upvalues:
    --  [1] t_1 (copy)

    if not gameProcessedEvent_1 then
        if
            input_1.UserInputType ~= Enum.UserInputType.Keyboard
            and input_1.UserInputType ~= Enum.UserInputType.Gamepad1
        then
            if input_1.UserInputType == Enum.UserInputType.MouseButton2 then
                t_1[Enum.UserInputType.MouseButton2.Name] = { Press = false, Time = tick() }
            end

            return
        end
    else
        return
    end

    t_1[input_1.KeyCode.Name] = { Press = false, Time = tick() }
end)
do
    local v22 = false
    t_1.Q.changed:connect(function(value) -- line: 235
        -- upvalues:
        --  [1] v22 (ref)
        --  [2] MainModule_m (copy)
        --  [3] BodyEffects (copy)
        --  [4] LocalPlayer_1 (copy)
        --  [5] v5 (copy)
        --  [6] MainEvent_2 (copy)

        if
            value
            and v22 == false
            and MainModule_m.Activate(BodyEffects)
            and LocalPlayer_1.DataFolder.Information:FindFirstChild("JJARC")
            and BodyEffects.Mask.Value == "[Breathing Mask]"
            and v5:FindFirstChild("In-gameMask")
        then
            v22 = true
            MainEvent_2:FireServer("BreathingHAMON")
            wait(2)
            v22 = false
        end
    end)
end
MainScreenGui:WaitForChild("Leaderboard")

if _G.LeaderBoardVisible == true or _G.LeaderBoardVisible == nil then
    MainScreenGui.Leaderboard.Visible = false
    _G.LeaderBoardVisible = false
else
    MainScreenGui.Leaderboard.Visible = false
end

_G.LeaderBoardVisible = _G.LeaderBoardVisible and false
t_1.Tab.changed:connect(function(value_1) -- line: 252
    -- upvalues:
    --  [1] MainScreenGui (copy)

    if value_1 then
        _G.LeaderBoardVisible = not _G.LeaderBoardVisible
        MainScreenGui.Leaderboard.Visible = _G.LeaderBoardVisible
    end
end)
do
    local v23 = false
    MainEvent_2.OnClientEvent:Connect(function(arg21, arg22) -- line: 261
        -- upvalues:
        --  [1] v5 (copy)
        --  [2] ReplicatedStorage_1 (copy)
        --  [3] LocalPlayer_1 (copy)

        if arg21 == "ScreenShake_01" then
            local now_1

            repeat
                wait()
                now_1 = tick()
                local v24 = math.random(-100, 100) / 500
                local v27 = math.random(-100, 100) / 500
                v5.Humanoid.CameraOffset = Vector3.new(v24, v27, math.random(-100, 100) / 500)
            until arg22 <= now_1 - tick()

            v5.Humanoid.CameraOffset = Vector3.new(0, 0, 0)

            return
        end

        if arg21 == "ScreenShake_02" then
            local now_3

            repeat
                wait()
                now_3 = tick()
                require(ReplicatedStorage_1.Modules.CameraShakerV2).CamShakeBig(
                    LocalPlayer_1.Character.HumanoidRootPart
                )
            until arg22 <= now_3 - tick()
        end
    end)
    MainEvent_2.OnClientEvent:Connect(function(arg23, arg24) -- line: 298
        -- upvalues:
        --  [1] v5 (copy)

        if arg23 == "ResetButtonHandler" then
            game:GetService("StarterGui"):SetCore("ResetButtonCallback", arg24)

            return
        end

        if arg23 == "BackpackBarHandler" then
            for _, val_1 in pairs(v5:GetChildren()) do
                if val_1:IsA("Tool") then
                    v5.Humanoid:UnequipTools()
                end
            end
        end
    end)
    local RenderSteppedConnection_2 = nil
    MainEvent_2.OnClientEvent:Connect(function(arg25, arg26, arg27, arg28) -- line: 314
        -- upvalues:
        --  [1] LocalPlayer_1 (copy)
        --  [2] RenderSteppedConnection_2 (ref)
        --  [3] ReplicatedStorage_1 (copy)

        if arg25 == "DomainExtentionCord" then
            local v30 = arg26:Clone()
            v30.Parent = game.Workspace.Ignored.Debris
            pcall(function() -- line: 320
                -- upvalues:
                --  [1] v30 (copy)
                --  [2] arg27 (copy)

                v30:FindFirstChild("SUKUNA").Humanoid:ApplyDescription(
                    game.Players:GetHumanoidDescriptionFromUserId(arg27.UserId)
                )
            end)
            local v31 = game.Lighting:FindFirstChild("Impact"):Clone()
            v31.Parent = LocalPlayer_1.PlayerGui
            v31.xD.Visible = true
            v31.xD.ImageTransparency = 0
            v31.xD.Image = "rbxassetid://8948489031"
            spawn(function() -- line: 328
                -- upvalues:
                --  [1] v31 (copy)

                v31.xD.Image = "rbxassetid://8948492434"
                wait(0.05)
                v31.xD.Image = "rbxassetid://8948495288"
                wait(0.05)
                v31.xD.Image = "rbxassetid://8948497605"
                wait(0.05)
                v31.xD.Image = "rbxassetid://8948499827"
                wait(0.05)
                v31.xD.Image = "rbxassetid://8948502136"
                wait(0.05)
                v31.xD.Image = "rbxassetid://8948507080"
                wait(0.05)
                v31.xD.Image = "rbxassetid://8948509660"
                wait(0.05)
                v31.xD.Image = "rbxassetid://8948511760"
                wait(0.05)
                v31.xD.Image = "rbxassetid://8948535014"
                wait(0.05)
                v31.xD.Image = "rbxassetid://8948537407"
                wait(0.05)
                v31.xD.Image = "rbxassetid://8948541133"
                wait(0.05)
                v31.xD.Image = "rbxassetid://8948544757"
                wait(0.05)
                v31.xD.Image = "rbxassetid://8948547631"
                wait(0.05)
                v31.xD.Image = "rbxassetid://8948549792"
                wait(0.05)
                v31.xD.Image = "rbxassetid://8948551887"
                wait(0.05)
                v31.xD.Image = "rbxassetid://8948554324"
                wait(0.05)
                v31.xD.Image = "rbxassetid://8948557160"
                wait(0.05)
                v31.xD.Image = "rbxassetid://8948559220"
                wait(0.05)
                v31.xD.Image = "rbxassetid://8948561468"
                wait(0.05)
                v31.xD.Image = "rbxassetid://8948563655"
                wait(0.05)
                v31.xD.BackgroundTransparency = 1
                v31.xD.Image = ""
            end)
            local RenderSteppedConnection = game:GetService("RunService").RenderStepped:Connect(function() -- line: 372
                -- upvalues:
                --  [1] v30 (copy)

                game.Workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable
                game.Workspace.CurrentCamera.CFrame = v30.CameraPart.CFrame
            end)
            spawn(function() -- line: 376
                -- upvalues:
                --  [1] arg28 (copy)

                require(arg28).cinematicCamera({ DurationInSeconds = 10 })
            end)
            task.delay(3, function() -- line: 381
                -- upvalues:
                --  [1] v31 (copy)

                spawn(function() -- line: 382
                    -- upvalues:
                    --  [1] v31 (ref)

                    for index = 1, 16 do
                        v31.Sukuna.Text = string.sub("Know your place,", 1, index)
                        wait()
                    end
                end)
            end)
            task.delay(6.7, function() -- line: 389
                -- upvalues:
                --  [1] v31 (copy)

                spawn(function() -- line: 390
                    -- upvalues:
                    --  [1] v31 (ref)

                    for index_1 = 1, 5 do
                        v31.Sukuna.Text = string.sub("fool.", 1, index_1)
                        wait()
                    end
                end)
            end)
            task.delay(10, function() -- line: 397
                -- upvalues:
                --  [1] RenderSteppedConnection (copy)
                --  [2] v30 (copy)
                --  [3] v31 (copy)

                RenderSteppedConnection:Disconnect()
                game.Workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
                v30:Destroy()
                v31:Destroy()
            end)

            return
        end

        if arg25 == "Camera" then
            if arg26 == "Setup" then
                game.Workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable
                RenderSteppedConnection_2 = game:GetService("RunService").RenderStepped:Connect(function() -- line: 407
                    -- upvalues:
                    --  [1] arg27 (copy)

                    if arg27 then
                        game.Workspace.CurrentCamera.CFrame = arg27.CFrame
                    end
                end)

                return
            end

            if arg26 == "Stop" then
                if RenderSteppedConnection_2 then
                    RenderSteppedConnection_2:Disconnect()
                end

                game.Workspace.CurrentCamera.CameraType = Enum.CameraType.Custom

                return
            end

            if arg26 == "CamEffects" then
                require(ReplicatedStorage_1.Modules.CameraEffects).cinematicCamera(
                    {
                        DurationInSeconds = arg27,
                        HumanoidRoot = LocalPlayer_1.Character.HumanoidRootPart
                    }
                )
            end
        end
    end)
    MainEvent_2.OnClientEvent:Connect(function(arg29, _, _) -- line: 434
        -- upvalues:
        --  [1] LocalPlayer_1 (copy)
        --  [2] TweenService (copy)
        --  [3] CurrentCamera_1 (copy)
        --  [4] v5 (copy)
        --  [5] CameraShaker_m (copy)

        if arg29 == "FireArrow_Cutscene" then
            local v32 = game.ReplicatedFirst.LoadChunks.Loads.C1:Clone()
            local v33 = game.ReplicatedFirst.LoadChunks.Loads.C2:Clone()
            local v34 = game.ReplicatedFirst.LoadChunks.Loads.C3:Clone()
            local v35 = game.ReplicatedFirst.LoadChunks.Loads.C4:Clone()
            local New = Instance.new("Folder")
            New.Name = "LightingConfigs"
            New.Parent = game.Workspace.Ignored

            for _, val_2 in pairs(game.Lighting:GetChildren()) do
                val_2.Parent = New
            end

            local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")
            ColorCorrectionEffect.Parent = game.Lighting
            local Atmosphere = Instance.new("Atmosphere")
            Atmosphere.Parent = game.Lighting
            Atmosphere.Density = 0.85
            v32.Parent = LocalPlayer_1.Character
            v32.HW.Part0 = LocalPlayer_1.Character.HumanoidRootPart
            v33.Parent = LocalPlayer_1.Character
            v33.HW.Part0 = LocalPlayer_1.Character.HumanoidRootPart
            v34.Parent = LocalPlayer_1.Character
            v34.HW.Part0 = LocalPlayer_1.Character.HumanoidRootPart
            v35.Parent = LocalPlayer_1.Character
            v35.HW.Part0 = LocalPlayer_1.Character.HumanoidRootPart
            TweenService:Create(
                v33.PointLight,
                TweenInfo.new(
                    0.5,
                    Enum.EasingStyle.Circular,
                    Enum.EasingDirection.InOut,
                    0,
                    false,
                    0
                ),
                { Brightness = 1, Range = 3.65 }
            ):Play()
            spawn(function() -- line: 474
                -- upvalues:
                --  [1] TweenService (ref)
                --  [2] ColorCorrectionEffect (copy)
                --  [3] CurrentCamera_1 (ref)
                --  [4] v32 (copy)
                --  [5] v33 (copy)
                --  [6] v34 (copy)
                --  [7] Atmosphere (copy)
                --  [8] New (copy)
                --  [9] v35 (copy)
                --  [10] v5 (ref)

                TweenService:Create(
                    ColorCorrectionEffect,
                    TweenInfo.new(
                        0.1,
                        Enum.EasingStyle.Circular,
                        Enum.EasingDirection.InOut,
                        0,
                        true,
                        0
                    ),
                    { Brightness = -1 }
                ):Play()
                wait(0.1)
                CurrentCamera_1.CameraType = Enum.CameraType.Scriptable
                CurrentCamera_1.CFrame = v32.CFrame
                wait(1.3)
                TweenService:Create(
                    ColorCorrectionEffect,
                    TweenInfo.new(
                        0.1,
                        Enum.EasingStyle.Circular,
                        Enum.EasingDirection.InOut,
                        0,
                        true,
                        0
                    ),
                    { Brightness = -1 }
                ):Play()
                wait(0.1)
                CurrentCamera_1.CFrame = v33.CFrame
                wait(1.7)
                TweenService:Create(
                    ColorCorrectionEffect,
                    TweenInfo.new(
                        0.1,
                        Enum.EasingStyle.Circular,
                        Enum.EasingDirection.InOut,
                        0,
                        true,
                        0
                    ),
                    { Brightness = -1 }
                ):Play()
                wait(0.1)
                CurrentCamera_1.CFrame = v34.CFrame
                wait(2.5)
                TweenService:Create(
                    ColorCorrectionEffect,
                    TweenInfo.new(
                        0.1,
                        Enum.EasingStyle.Circular,
                        Enum.EasingDirection.InOut,
                        0,
                        true,
                        0
                    ),
                    { Brightness = -1 }
                ):Play()
                wait(0.1)
                TweenService:Create(
                    game.Lighting,
                    TweenInfo.new(
                        0.1,
                        Enum.EasingStyle.Circular,
                        Enum.EasingDirection.InOut,
                        0,
                        false,
                        0
                    ),
                    {
                        Brightness = 0,
                        EnvironmentDiffuseScale = 0,
                        EnvironmentSpecularScale = 0,
                        ClockTime = 0
                    }
                ):Play()
                Atmosphere:Destroy()

                for _, child_1 in pairs(New:GetChildren()) do
                    child_1.Parent = game.Lighting
                end

                New:Destroy()
                CurrentCamera_1.CFrame = v35.CFrame
                CurrentCamera_1.CameraType = Enum.CameraType.Custom
                v32:Destroy()
                v33:Destroy()
                v34:Destroy()
                v35:Destroy()
                wait(3)
                require(game.ReplicatedStorage.Modules.CameraShakerV2).CamShakeBig(
                    v5.HumanoidRootPart
                )
                CurrentCamera_1.FieldOfView = 120
                TweenService:Create(
                    ColorCorrectionEffect,
                    TweenInfo.new(
                        0.05,
                        Enum.EasingStyle.Linear,
                        Enum.EasingDirection.InOut,
                        0,
                        true,
                        0
                    ),
                    { Contrast = -10, Saturation = 10 }
                ):Play()
                wait(0.1)
                TweenService:Create(
                    CurrentCamera_1,
                    TweenInfo.new(
                        0.2,
                        Enum.EasingStyle.Circular,
                        Enum.EasingDirection.Out,
                        0,
                        false,
                        0
                    ),
                    { FieldOfView = 70 }
                ):Play()
                TweenService:Create(
                    ColorCorrectionEffect,
                    TweenInfo.new(
                        0.05,
                        Enum.EasingStyle.Linear,
                        Enum.EasingDirection.InOut,
                        0,
                        true,
                        0
                    ),
                    { Contrast = 10, Saturation = 10 }
                ):Play()
                wait(0.2)
                task.delay(1, function() -- line: 532
                    -- upvalues:
                    --  [1] ColorCorrectionEffect (ref)

                    ColorCorrectionEffect:Destroy()
                end)
            end)
            TweenService:Create(
                game.Lighting,
                TweenInfo.new(
                    0.05,
                    Enum.EasingStyle.Linear,
                    Enum.EasingDirection.InOut,
                    0,
                    true,
                    0
                ),
                {
                    Brightness = 0,
                    EnvironmentDiffuseScale = 0,
                    EnvironmentSpecularScale = 0,
                    ClockTime = 0
                }
            ):Play()

            return
        end

        if arg29 == "ExplosionShake_01" then
            local v55 = CameraShaker_m.new(Enum.RenderPriority.Camera.Value, function(arg32) -- line: 545
                workspace.CurrentCamera.CFrame *= arg32
            end)
            v55:Start()
            v55:BoomDead(CameraShaker_m.Presets.Explosion)
        end
    end)
    local v58 = MainScreenGui.Leaderboard:FindFirstChild("TextButton")

    if not v58 then
        v58 = Instance.new("TextButton")
    end

    v58 = v58.MouseButton1Click
    v58:connect(function() -- line: 554
        -- upvalues:
        --  [1] v23 (ref)
        --  [2] MainScreenGui (copy)

        if v23 == false then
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
            MainScreenGui.Leaderboard.TextButton.BackgroundColor3 = Color3.fromRGB(255, 131, 131)
        end

        wait(0.5)
        v23 = not v23
    end)
end
local v59 = false
t_1.LeftShift.changed:connect(function(arg33, _, _) -- line: 574
    -- upvalues:
    --  [1] v59 (ref)

    if _G.AutoSprint == true then
        v59 = true

        return
    end

    if arg33 then
        v59 = true

        return
    end

    v59 = false
end)
t_1.ButtonL3.changed:connect(function(value_2) -- line: 586
    -- upvalues:
    --  [1] v59 (ref)

    if value_2 then
        v59 = true

        return
    end

    v59 = false
end)
do
    local v60 = false
    ContextActionService_1:BindAction("Sprint", function(_, arg38) -- line: 594
        -- upvalues:
        --  [1] v60 (ref)
        --  [2] v59 (ref)

        if arg38 and arg38 == Enum.UserInputState.Begin then
            v60 = not v60
            v59 = v60
        end
    end, true, "Sprint")
end
ContextActionService_1:SetImage("Sprint", "rbxassetid://105497026445219")
ContextActionService_1:SetPosition("Sprint", UDim2.new(0.65, 0, 0, 0))
local v61 = true
local v62 = false
t_1.MouseButton2.changed:connect(function(arg39, _, _) -- line: 604
    -- upvalues:
    --  [1] v61 (ref)
    --  [2] v62 (ref)

    if v61 == false then
        return
    end

    v62 = arg39

    if v62 == false then
        v61 = false
        wait(0.1)
        v61 = true
    end
end)
t_1.ButtonL2.changed:connect(function(value_3) -- line: 615
    -- upvalues:
    --  [1] v61 (ref)
    --  [2] v62 (ref)

    if v61 == false then
        return
    end

    v62 = value_3

    if v62 == false then
        v61 = false
        wait(0.1)
        v61 = true
    end
end)
do
    local v63 = false

    local function v28_1() --[[ v28 ]] -- line: 627
        -- upvalues:
        --  [1] v63 (ref)
        --  [2] MainModule_m (copy)
        --  [3] BodyEffects (copy)
        --  [4] v5 (copy)
        --  [5] animationTrack_3 (copy)
        --  [6] MainEvent_2 (copy)

        if v63 == false and MainModule_m.Activate(BodyEffects) then
            v63 = true
            local v67 = workspace:FindPartOnRayWithIgnoreList(
                Ray.new(v5.LowerTorso.Position, (Vector3.new(0, -v5.UpperTorso.Size.y * 4.5, 0))),
                { v5, unpack(MainModule_m.Ignored) }
            )
            local v68 = nil

            if v67 and v67:IsDescendantOf(workspace.Players) then
                v68 = v67.Parent:FindFirstChild("Humanoid") or v67.Parent.Parent:FindFirstChild(
                    "Humanoid"
                ) or v67.Parent.Parent.Parent:FindFirstChild("Humanoid")
            end

            if v68 then
                animationTrack_3:Play(0.100000001, 1, 1.5)
                wait(0.75)
                MainEvent_2:FireServer("Stomp")
                wait(0.4)
            end

            v63 = false
        end
    end

    ContextActionService_1:BindAction("Stomp", v28_1, true, "Stomp")
    ContextActionService_1:SetImage("Stomp", "rbxassetid://121568303097283")
    ContextActionService_1:SetPosition("Stomp", UDim2.new(0.65, 0, 0, -35))
    t_1.E.changed:connect(function(arg43, _, _) -- line: 647
        -- upvalues:
        --  [1] v28_1 (copy)

        if arg43 then
            v28_1()
        end
    end)
    t_1.DPadDown.changed:connect(function(value_4) -- line: 652
        -- upvalues:
        --  [1] v28_1 (copy)

        if value_4 then
            v28_1()
        end
    end)
end
do
    local v70 = false
    local v71 = false
    ContextActionService_1:BindAction("Crouch", function(arg47, arg48) -- line: 659
        -- upvalues:
        --  [1] v70 (ref)
        --  [2] v71 (ref)

        if arg48 then
            if arg48 == Enum.UserInputState.Begin then
                v70 = not v70
                arg47 = v70
            else
                arg47 = v70
            end
        end

        v71 = arg47
    end, true, "Crouch")
    ContextActionService_1:SetImage("Crouch", "rbxassetid://90421147543439")
    ContextActionService_1:SetPosition("Crouch", UDim2.new(0.65, 0, 0, 35))
    t_1.LeftControl.changed:connect(function(arg49, _, _) -- line: 672
        -- upvalues:
        --  [1] v71 (ref)

        v71 = arg49
    end)
    t_1.ButtonB.changed:connect(function(value_5) -- line: 675
        -- upvalues:
        --  [1] v71 (ref)

        v71 = value_5
    end)
    do
        local v72 = false

        local function v31_1() --[[ v31 ]] -- line: 679
            -- upvalues:
            --  [1] v72 (ref)
            --  [2] BodyEffects (copy)
            --  [3] v5 (copy)
            --  [4] MainEvent_2 (copy)

            if
                v72 == false
                and BodyEffects.Attacking.Value == false
                and BodyEffects["K.O"].Value == false
                and v5:FindFirstChild("GRABBING_CONSTRAINT") == nil
            then
                v72 = true
                MainEvent_2:FireServer("Grabbing", false)
                wait(0.5)
                v72 = false
            end
        end

        ContextActionService_1:BindAction("Carry", v31_1, true, "Carry")
        ContextActionService_1:SetImage("Carry", "rbxassetid://71768558085999")
        ContextActionService_1:SetPosition("Carry", UDim2.new(0.65, 0, 0, -70))
        t_1.G.changed:connect(function(arg53, _, _) -- line: 690
            -- upvalues:
            --  [1] v31_1 (copy)

            if arg53 then
                v31_1()
            end
        end)
        t_1.DPadUp.changed:connect(function(value_6) -- line: 695
            -- upvalues:
            --  [1] v31_1 (copy)

            if value_6 then
                v31_1()
            end
        end)
    end
    do
        local t_16 = {
            ["[RPG]"] = 1,
            ["[Flamethrower]"] = 1,
            ["[GrenadeLauncher]"] = 1,
            ["[Sniper]"] = 1.5,
            ["[EXP-SG]"] = 1.5,
            ["[Rifle]"] = { Reload = 1, Type = "Speed" },
            ["[Revolver]"] = 1,
            ["[Heart Gun]"] = 1,
            ["[Double-Barrel SG]"] = 1,
            ["[Flintlock]"] = 1,
            ["[Banana Gun]"] = 1,
            ["[Shark Gun]"] = 1,
            ["[Deagle]"] = 1,
            ["[AK47]"] = 1,
            ["[AR]"] = 1,
            ["[AUG]"] = 1,
            ["[Glock]"] = 1,
            ["[Silencer]"] = 1,
            ["[DrumGun]"] = 1,
            ["[LMG]"] = 1,
            ["[TacticalShotgun]"] = { Reload = 2, Type = "Multi" },
            ["[Shotgun]"] = { Reload = 1, Type = "Multi" },
            ["[Automatic RPG]"] = { Reload = 0.5, Type = "Multi" },
            ["[P90]"] = 1,
            ["[SMG]"] = 1,
            ["[UMP]"] = 1,
            ["[SilencerAR]"] = 1
        }

        if script:FindFirstChild("GunAnimations") then
            local GunAnimations = script:FindFirstChild("GunAnimations")

            if GunAnimations:FindFirstChild("Reload") then
                t_4.Reload = Humanoid:LoadAnimation(GunAnimations.Reload)
            end
        end

        local function SetReloadIndicator(arg57, arg58) -- line: 750
            -- upvalues:
            --  [1] LocalPlayer_1 (copy)

            local v73 = LocalPlayer_1.Character
            local v74 = v73

            if v74 then
                v74 = v73:FindFirstChild("BodyEffects")
            end

            v73 = v74

            if v73 then
                v73 = v74:FindFirstChild("Reload")
            end

            if not v73 or not arg57 then
                return
            end

            v74 = workspace:GetServerTimeNow()
            v73:SetAttribute("IndicatorTool", arg57.Name)
            v73:SetAttribute("StartedAt", v74)
            v73:SetAttribute(
                "EndsAt",
                if type(arg58) == "number" and arg58 > 0 then v74 + arg58 else nil
            )
        end

        local function ClearReloadIndicator() -- line: 763
            -- upvalues:
            --  [1] LocalPlayer_1 (copy)

            local v76 = LocalPlayer_1.Character
            local v77 = v76

            if v77 then
                v77 = v76:FindFirstChild("BodyEffects")
            end

            v76 = v77

            if v76 then
                v76 = v77:FindFirstChild("Reload")
            end

            if not v76 then
                return
            end

            v76:SetAttribute("IndicatorTool", nil)
            v76:SetAttribute("StartedAt", nil)
            v76:SetAttribute("EndsAt", nil)
        end

        local function Reload_1() --[[ Reload ]] -- line: 775
            -- upvalues:
            --  [1] LocalPlayer_1 (copy)
            --  [2] t_16 (copy)
            --  [3] t_4 (copy)
            --  [4] SetReloadIndicator (copy)
            --  [5] ClearReloadIndicator (copy)

            local Tool = LocalPlayer_1.Character:FindFirstChildOfClass("Tool")

            if Tool and Tool.Ammo.Value ~= Tool.MaxAmmo.Value and t_16[Tool.Name] and t_4 then
                if
                    LocalPlayer_1.Character.BodyEffects.Reload.Value ~= false
                    or LocalPlayer_1.Character.BodyEffects["K.O"].Value ~= false
                    or LocalPlayer_1.Character.BodyEffects.Attacking.Value ~= false
                    or LocalPlayer_1.Character:FindFirstChild("GRABBING_CONSTRAINT")
                    or LocalPlayer_1.Character.BodyEffects.Grabbed.Value ~= nil
                then
                    return
                end

                if t_4.Reload then
                    if typeof(t_16[Tool.Name]) ~= "table" then
                        t_4.Reload:Play(0.100000001, 1, 0.4)
                        LocalPlayer_1.Character.BodyEffects.Reload.Value = true
                        SetReloadIndicator(Tool, t_16[Tool.Name])
                        task.wait(t_16[Tool.Name])
                        LocalPlayer_1.Character.BodyEffects.Reload.Value = false
                        ClearReloadIndicator()
                        Tool.Ammo.Value = Tool.MaxAmmo.Value

                        return
                    end

                    if t_16[Tool.Name].Type == "Multi" then
                        local minimum = math.min(
                            Tool.MaxAmmo.Value - Tool.Ammo.Value,
                            Tool.MaxAmmo.Value
                        )
                        LocalPlayer_1.Character.BodyEffects.Reload.Value = true
                        SetReloadIndicator(Tool, minimum * t_4.Reload.Length)

                        for _ = 1, minimum do
                            local Reload = t_4.Reload
                            Reload:Play()
                            Reload.Stopped:Wait()
                        end

                        LocalPlayer_1.Character.BodyEffects.Reload.Value = false
                        ClearReloadIndicator()
                        Tool.Ammo.Value = Tool.MaxAmmo.Value

                        return
                    end

                    if t_16[Tool.Name].Type == "Speed" then
                        t_4.Reload:Play()
                        LocalPlayer_1.Character.BodyEffects.Reload.Value = true
                        SetReloadIndicator(Tool, t_16[Tool.Name].Reload)
                        task.wait(t_16[Tool.Name].Reload)
                        LocalPlayer_1.Character.BodyEffects.Reload.Value = false
                        ClearReloadIndicator()
                        Tool.Ammo.Value = Tool.MaxAmmo.Value
                    end
                end
            end
        end

        ContextActionService_1:BindAction("Reload", function() -- line: 832
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] v5 (copy)
            --  [3] MainEvent_2 (copy)
            --  [4] Reload_1 (copy)

            local v78 = MainModule_m.GunHold(v5)

            if v78 then
                MainEvent_2:FireServer("Reload", v78[1])
                Reload_1()
            end
        end, true, "Reload")
        ContextActionService_1:SetImage("Reload", "rbxassetid://81090577835733")
        ContextActionService_1:SetPosition("Reload", UDim2.new(0.65, 0, 0, -105))
        t_1.R.changed:connect(function(arg59, _, _) -- line: 842
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] v5 (copy)
            --  [3] MainEvent_2 (copy)
            --  [4] Reload_1 (copy)

            if not arg59 then
                return
            end

            local v79 = MainModule_m.GunHold(v5)

            if v79 then
                MainEvent_2:FireServer("Reload", v79[1])
                Reload_1()
            end
        end)
        t_1.ButtonX.changed:connect(function(value_7) -- line: 852
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] v5 (copy)
            --  [3] MainEvent_2 (copy)
            --  [4] Reload_1 (copy)

            if not value_7 then
                return
            end

            local v80 = MainModule_m.GunHold(v5)

            if v80 then
                MainEvent_2:FireServer("Reload", v80[1])
                Reload_1()
            end
        end)
        task.spawn(function() -- line: 863
            -- upvalues:
            --  [1] LocalPlayer_1 (copy)
            --  [2] t_16 (copy)
            --  [3] MainModule_m (copy)
            --  [4] v5 (copy)
            --  [5] MainEvent_2 (copy)
            --  [6] Reload_1 (copy)

            while true do
                if not task.wait(0.1) then
                    break
                end

                if _G.AutoReload ~= true then
                    continue
                end

                local Tool_1 = LocalPlayer_1.Character:FindFirstChildOfClass("Tool")
                local v81 = Tool_1

                if v81 then
                    v81 = Tool_1:FindFirstChild("Ammo")
                end

                if Tool_1 and v81 and v81.Value == 0 and t_16[Tool_1.Name] then
                    local v82 = MainModule_m.GunHold(v5)

                    if not v82 then
                        continue
                    end

                    MainEvent_2:FireServer("Reload", v82[1])
                    Reload_1()
                end
            end
        end)
    end
    local v83 = false
    do
        local v84 = false

        if MainModule_m.IsMobile() then
            MainScreenGui.ShootButton.MouseButton1Down:Connect(function() -- line: 883
                -- upvalues:
                --  [1] v83 (ref)

                if v83 == false then
                    v83 = true
                end
            end)
            MainScreenGui.ShootButton.MouseButton1Up:Connect(function() -- line: 889
                -- upvalues:
                --  [1] v83 (ref)

                if v83 == true then
                    v83 = false
                end
            end)
            MainScreenGui.ChargeButton.MouseButton1Down:Connect(function() -- line: 895
                -- upvalues:
                --  [1] v84 (ref)

                if v84 == false then
                    v84 = true
                end
            end)
            MainScreenGui.ChargeButton.MouseButton1Up:Connect(function() -- line: 901
                -- upvalues:
                --  [1] v84 (ref)

                if v84 == true then
                    v84 = false
                end
            end)
        end
    end

    if MainModule_m.IsMobile() then
        MainScreenGui.Crew.BottomLeft.MouseLock.Visible = true
        MainScreenGui.Slide.Visible = true
        _G.UpdateAimed(false)
    end

    _G.MobileShiftLock = false
    do
        local v85 = false
        MainScreenGui.Crew.BottomLeft.MouseLock.Activated:connect(function() -- line: 914
            -- upvalues:
            --  [1] v85 (ref)
            --  [2] v62 (ref)
            --  [3] MainScreenGui (copy)

            v85 = not v85

            if v85 then
                v62 = true
                MainScreenGui.Aim.Visible = true
                MainScreenGui.Aim.Position = UDim2.new(0.5, 0, 0.5, -19)
            else
                v62 = false
                MainScreenGui.Aim.Visible = true
            end

            _G.MobileShiftLock = v85
            _G.UpdateAimed(v85)
        end)
    end
    workspace.DescendantAdded:connect(function(descendant_11: Instance) -- line: 928
        if _G.BloodEffectsEnabled == false then
            if descendant_11.Name == "Blood_Decal" then
                descendant_11.Transparency = 1

                return
            end

            if descendant_11.Name == "BloodParticle" then
                descendant_11.Transparency = NumberSequence.new(1)
            end

            if
                descendant_11:IsA("ParticleEmitter")
                and descendant_11.Parent
                and descendant_11.Parent.Name == "BloodPart"
            then
                descendant_11.Transparency = NumberSequence.new(1)
            end
        end
    end)
    MainEvent_2.OnClientEvent:Connect(function(arg64, arg65, arg66) -- line: 943
        if _G.KillSoundEnabled and arg64 and arg65 and arg66 and arg64 == "KillSound" then
            local KillSound_Sound = Instance.new("Sound")
            KillSound_Sound.Name = "KillSound"
            KillSound_Sound.SoundId = arg65
            KillSound_Sound.Parent = arg66
            KillSound_Sound.Volume = 1.5
            KillSound_Sound.MaxDistance = 130
            KillSound_Sound:Play()
        end
    end)
    Table = { timer = tick(), times = 0, disabling = false }
    LocalPlayer_1.Backpack.ChildAdded:connect(function(child_26: Instance) -- line: 964
        if child_26:IsA("Tool") then
            if tick() - Table.timer < 0.1 then
                Table.times += 1
            else
                Table.times = 0
            end

            if Table.times >= 4 and Table.disabling == false then
                Table.disabling = true
                delay(1, function() -- line: 974
                    Table.disabling = false
                end)
            end

            Table.timer = tick()
        end
    end)
    MainScreenGui:WaitForChild("AmmoFrame")
    do
        local AmmoFrame = MainScreenGui.AmmoFrame
        AmmoFrame.Visible = false
    end
    BodyEffects:WaitForChild("K.O")
    BodyEffects["K.O"].Changed:Connect(function(arg68) -- line: 988
        -- upvalues:
        --  [1] v5 (copy)
        --  [2] CurrentCamera_1 (copy)

        if arg68 then
            local UpperTorso = v5:FindFirstChild("UpperTorso")

            if UpperTorso then
                CurrentCamera_1.CameraSubject = UpperTorso
            end

            game:GetService("StarterGui"):SetCore("ResetButtonCallback", false)

            for _, val_3 in pairs(v5:GetChildren()) do
                if val_3:IsA("Tool") and not val_3:GetAttribute("IsAGun") then
                    v5.Humanoid:UnequipTools()
                end
            end

            if script.Parent:FindFirstChild("TopbarPlus") then
                script.Parent:FindFirstChild("TopbarPlus").Enabled = false
            end

            return
        end

        if v5:FindFirstChild("Humanoid") then
            CurrentCamera_1.CameraSubject = v5.Humanoid
        end

        game:GetService("StarterGui"):SetCore("ResetButtonCallback", true)

        if script.Parent:FindFirstChild("TopbarPlus") then
            script.Parent:FindFirstChild("TopbarPlus").Enabled = true
        end
    end)
    LocalPlayer_1:WaitForChild("DataFolder")
    LocalPlayer_1.DataFolder:WaitForChild("Currency")
    game:GetService("StarterGui"):SetCore("ResetButtonCallback", true)
    local Value_17 = nil

    local function StreaksFUNCTION(arg69) -- line: 1021
        -- upvalues:
        --  [1] MainModule_m (copy)
        --  [2] MainScreenGui (copy)

        script.Kill:Play()

        if arg69 > 0 then
            arg69 = "+" .. MainModule_m.AddComma(arg69) .. " Streak"
        else
            arg69 = "-" .. MainModule_m.AddComma((math.abs(arg69))) .. " Streak"
        end

        local MONEYDELTA_TextLabel = Instance.new("TextLabel")
        MONEYDELTA_TextLabel.Name = "MONEYDELTA"
        MONEYDELTA_TextLabel.Text = arg69
        MONEYDELTA_TextLabel.BackgroundTransparency = 1
        MONEYDELTA_TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        MONEYDELTA_TextLabel.Position = UDim2.new(0.5, 0, 0, 40)
        MONEYDELTA_TextLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
        MONEYDELTA_TextLabel.Size = UDim2.new(0, 50, 0, 50)
        MONEYDELTA_TextLabel.Font = Enum.Font.Highway
        MONEYDELTA_TextLabel.TextSize = 25
        MONEYDELTA_TextLabel.Parent = MainScreenGui
        delay(0.3, function() -- line: 1041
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

    _G.SuppressStreakPopup = false
    _G.PendingStreakDelta = nil
    do
        local function StreakChangeFunction() -- line: 1051
            -- upvalues:
            --  [1] Value_17 (ref)
            --  [2] LocalPlayer_1 (copy)
            --  [3] StreaksFUNCTION (copy)

            if Value_17 ~= nil then
                local v91 = LocalPlayer_1:WaitForChild("DataFolder"):WaitForChild("Information"):WaitForChild(
                    "Streaks"
                ).Value - Value_17

                if _G.SuppressStreakPopup then
                    _G.PendingStreakDelta = (_G.PendingStreakDelta or 0) + v91
                else
                    StreaksFUNCTION(v91)
                end
            end

            Value_17 = LocalPlayer_1:WaitForChild("DataFolder"):WaitForChild("Information"):WaitForChild(
                "Streaks"
            ).Value
        end

        LocalPlayer_1:WaitForChild("DataFolder"):WaitForChild("Information"):WaitForChild("Streaks"):GetPropertyChangedSignal(
            "Value"
        ):Connect(function() -- line: 1064
            -- upvalues:
            --  [1] BodyEffects (copy)
            --  [2] StreakChangeFunction (copy)

            if BodyEffects["K.O"].Value == false then
                StreakChangeFunction()
            end
        end)
        StreakChangeFunction()
    end
    BodyEffects:WaitForChild("GunShotChanges")
    BodyEffects.GunShotChanges:GetPropertyChangedSignal("Value"):Connect(function() -- line: 1074
        -- upvalues:
        --  [1] MainModule_m (copy)
        --  [2] v5 (copy)
        --  [3] CurrentCamera_1 (copy)
        --  [4] animationTrack_1 (copy)
        --  [5] animationTrack_2 (copy)

        local v92 = MainModule_m.GunHold(v5)

        if v92 == nil or v92 == false or v92[1].Name == "[Flamethrower]" then
            return
        end

        local v93 = if not (math.random() > 0.5) then -0.008726646259971648 else 0.008726646259971648
        CurrentCamera_1.CFrame = CurrentCamera_1.CFrame * CFrame.Angles(
            0.004363323129985824,
            v93 * 0.5,
            0
        )

        if
            _G.Aimed
            or v92[1].Name == "[Shotgun]"
            or v92[1].Name == "[Sniper]"
            or v92[1].Name == "[Rifle]"
            or v92[1].Name == "[TacticalShotgun]"
            or v92[1].Name == "[AR]"
            or v92[1].Name == "[AUG]"
            or v92[1].Name == "[AK47]"
            or v92[1].Name == "[LMG]"
            or v92[1].Name == "[SilencerAR]"
            or v92[1].Name == "[Automatic RPG]"
        then
            animationTrack_1:Play()

            return
        end

        CurrentCamera_1.CFrame = CurrentCamera_1.CFrame * CFrame.Angles(
            0.004363323129985824,
            v93 * 0.5,
            0
        )
        animationTrack_2:Play(0.100000001, 1, 1.25)
    end)

    game:GetService("ReplicatedStorage").RemoteFunction.RemoteFunction.OnClientInvoke = function(
        arg70,
        ...
    ) --[[ OnClientInvoke ]] -- line: 1112
        -- upvalues:
        --  [1] MainModule_m (copy)
        --  [2] v5 (copy)
        --  [3] mouse_1 (copy)
        --  [4] animationTrack_1 (copy)

        if arg70 == "Aim" then
            local v98, v99 = ...
            local v100 = MainModule_m.GunHold(v5)

            if v100 == nil or v100 == false then
                return
            end

            local v101 = not v100 or not v100[1] or not (v100[1].Ammo.Value <= 0)
            local Unit

            if
                _G.Aimed
                or v100[1].Name == "[Shotgun]"
                or v100[1].Name == "[Automatic RPG]"
                or v100[1].Name == "[Rifle]"
                or v100[1].Name == "[AR]"
            then
                Unit = (mouse_1.Hit.p - v98).unit

                if v101 then
                    animationTrack_1:Play()
                end
            else
                local P = mouse_1.Hit.p
                local v104 = math.random() > 0.5 and math.random() or math.random() * -1
                Unit = (P + Vector3.new(0, v104, 0) - v98).unit

                if v101 then
                    animationTrack_1:Play(0.100000001, 1, 1.25)
                end
            end

            if _G.GUN_COMBAT_TOGGLE then
                if v99 ~= true then
                    for _, val_4 in pairs(workspace.Players:GetChildren()) do
                        if
                            val_4 ~= v5
                            and val_4:FindFirstChild("Humanoid")
                            and val_4.Humanoid.Health > 0
                            and val_4:FindFirstChild("UpperTorso")
                            and (val_4.UpperTorso.Position - v5.UpperTorso.Position).magnitude < 5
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
            if arg70 == "MOUSEPOS" then
                return mouse_1.Hit.p
            end

            if arg70 == "CLOSECOMBAT" then
                for _, val_5 in pairs(workspace.Players:GetChildren()) do
                    if
                        val_5 ~= v5
                        and val_5:FindFirstChild("Humanoid")
                        and val_5.Humanoid.Health > 0
                        and val_5:FindFirstChild("UpperTorso")
                        and (val_5.UpperTorso.Position - v5.UpperTorso.Position).magnitude < 5
                    then
                        return true
                    end
                end

                return false
            end

            return
        end
    end

    Main = false
    CurrentCamera_1:ClearAllChildren()
    local v107 = 0
    local CombatLog = MainScreenGui:WaitForChild("CombatLog")
    local v108 = false
    local v109 = false
    MainEvent_2:FireServer("IS_MOBILE", MainModule_m.IsMobile())

    if _G.updateFerrisWheel == nil then
        _G.updateFerrisWheel = false
        _G.updateBullAnimation = false
    end

    mouse_1.TargetFilter = workspace:WaitForChild("Ignored", math.huge)

    local _ = function(arg71) --[[ BRWinner ]] -- line: 1187
        -- upvalues:
        --  [1] MainScreenGui (copy)

        local Winner = MainScreenGui.Winner
        Winner.Visible = true
        local v110, _ = game.Players:GetUserThumbnailAsync(
            arg71.UserId,
            Enum.ThumbnailType.HeadShot,
            Enum.ThumbnailSize.Size420x420
        )
        Winner.WinnerIcon.Image = v110
        Winner.WinnerIcon.WinnerName.Text = arg71.Name .. " has won!"
    end

    local _ = {}
    local _ = { "19323823", "19323854" }
    local _ = { "19003948", "19003957", "19003971", "19003978", "19003982", "19003990", "19003998" }
    local v112 = false

    local _ = function() --[[ skinsDebounceActi ]] -- line: 1204
        -- upvalues:
        --  [1] v112 (ref)
        --  [2] MainScreenGui (copy)

        if v112 == false then
            v112 = true
            MainScreenGui.WeaponSkinsGUI.Visible = not MainScreenGui.WeaponSkinsGUI.Visible
            task.wait(0.01)
            task.wait(0.5)
            v112 = false
        end
    end

    MainEvent_2.OnClientEvent:Connect(function(arg72, arg73, arg74) -- line: 1218
        if arg72 == "Atomic_Require" then
            require(arg73).Startup(arg74)
        end
    end)
    MainEvent_2.OnClientEvent:Connect(function(arg75, arg76, arg77) -- line: 1223
        if arg75 == "Atomic_Require" then
            require(arg76).Startup(arg77)
        end
    end)
    MainEvent_2.OnClientEvent:connect(function(arg78, ...) -- line: 1228
        -- upvalues:
        --  [1] MainScreenGui (copy)
        --  [2] RunService_1 (copy)
        --  [3] v5 (copy)
        --  [4] CurrentCamera_1 (copy)
        --  [5] MainEvent_2 (copy)
        --  [6] t_2 (ref)
        --  [7] MainModule_m (copy)
        --  [8] v107 (ref)
        --  [9] StarterGui_1 (copy)
        --  [10] WeaponSkinsGUI (copy)

        if arg78 == "ShotFrom" then
            local v113 = ...
            local v115 = game:GetService("ReplicatedStorage").DMGIndicator:Clone()
            local DamageIndicator = MainScreenGui.DamageIndicator
            v115.Parent = DamageIndicator
            v115.Visible = true

            for index_3 = 0, 1, 0.01 do
                RunService_1.Heartbeat:wait()
                local Position_1 = v5.LowerTorso.Position
                local Unit_1 = (v113 - Position_1).unit
                local New_2 = CFrame.new(Position_1):toObjectSpace(CurrentCamera_1.CFrame).p.unit
                v115.Rotation = math.deg((math.atan2(Unit_1.x, -Unit_1.z))) + math.deg(
                    (math.atan2(New_2.x, New_2.z))
                )
                v115.ImageTransparency = index_3
            end

            v115:Destroy()

            return
        end

        if arg78 == "MainCrewUpdate" then
            MainEvent_2:FireServer("GetTopCrews")

            return
        end

        if arg78 == "TopCrews" then
            local v123 = ...
            pcall(function() -- line: 1252
                -- upvalues:
                --  [1] v123 (copy)

                if updateCrewLeaderboard then
                    updateCrewLeaderboard(v123)
                end
            end)

            for _, val_6 in pairs(t_2) do
                val_6:Destroy()
            end

            t_2 = {}

            for _, val_7 in ipairs(v123) do
                local v127 = val_7[1]
                local v128 = val_7[2]
                local v129 = val_7[3]
                local v130 = MainScreenGui:WaitForChild("TopCrew"):WaitForChild("ScrollingFrame"):WaitForChild(
                    "Template"
                ):Clone()
                v130.Name = v127
                v130.Visible = true
                v130.Crew.Text = `ID: {v127}`
                v130.CrewName.Text = `Name: {v129}`
                v130.Stomps.Text = `Stomps: {MainModule_m.AddComma(v128)}`
                v130.CrewImage.Image = `rbxthumb://type=GroupIcon&id={v127}&w=150&h=150`
                v130.Parent = MainScreenGui:WaitForChild("TopCrew"):WaitForChild("ScrollingFrame")
                v130.Join.ImageButton.MouseButton1Click:Connect(function() -- line: 1274
                    -- upvalues:
                    --  [1] MainEvent_2 (ref)
                    --  [2] v127 (copy)

                    MainEvent_2:FireServer("JoinCrew", v127)
                end)
                table.insert(t_2, v130)
            end

            return
        end

        if arg78 == "CombatLog" then
            v107 = ...

            return
        end

        if arg78 == "Notification" then
            local v133 = ...
            StarterGui_1:SetCore(
                "SendNotification",
                { Title = v133[1], Text = v133[2], Duration = v133[3] }
            )
            script:WaitForChild("Notification"):Play()

            return
        end

        local New_3
        local v146, v148

        if arg78 == "Notified" then
            New_3 = Instance.new("TextLabel")
            New_3.Size = UDim2.new(1, 0, 1, 0)
            New_3.BackgroundColor3 = Color3.new(0.192157, 0.192157, 0.192157)
            New_3.BackgroundTransparency = 0
            New_3.Text = ...
            New_3.TextColor3 = Color3.new(0.956863, 0.956863, 0.956863)
            New_3.TextStrokeTransparency = 0
            New_3.TextStrokeColor3 = Color3.new(0.184314, 0.184314, 0.184314)
            New_3.TextSize = 30
            New_3.ZIndex = 10
            New_3.Font = Enum.Font.Oswald
            New_3.Parent = MainScreenGui.Notified
            wait(1.6)
            v146 = game:GetService("TweenService")
            v146:Create(
                New_3,
                TweenInfo.new(2, Enum.EasingStyle.Linear),
                { TextTransparency = 1, TextStrokeTransparency = 1 }
            ):Play()
            v148 = 2
            wait(v148)
            New_3:Destroy()
            script.Notification:Play()

            return
        end

        if arg78 == "FerrisWheelUPDATE" then
            New_3, v146, v148 = ...
            task.spawn(function() -- line: 1322
                -- upvalues:
                --  [1] New_3 (copy)
                --  [2] v146 (copy)
                --  [3] v148 (copy)

                if _G.updateFerrisWheel == false then
                    _G.updateFerrisWheel = true
                    local Wheel = New_3:WaitForChild("Wheel")
                    local Center = Wheel:WaitForChild("Center")

                    for _, val_8 in pairs(Wheel:GetDescendants()) do
                        if val_8:IsA("BasePart") and val_8 ~= Center then
                            val_8.Anchored = false
                        end
                    end

                    local t_23 = {}

                    for _, val_9 in pairs(Wheel:GetDescendants()) do
                        if val_9:IsA("RopeConstraint") then
                            table.insert(t_23, { val_9.Attachment0, val_9.Attachment1 })
                        end
                    end

                    _G.updateFerrisWheel = t_23
                else
                    while true do
                        if _G.updateFerrisWheel ~= true then
                            break
                        end

                        task.wait()
                    end
                end

                New_3.Wheel.Center.CFrame = v146 * CFrame.Angles(-1.5707963267948966, 0, 0)
                game:GetService("TweenService"):Create(
                    New_3.Wheel.Center,
                    TweenInfo.new(v148, Enum.EasingStyle.Linear),
                    { CFrame = v146 }
                ):Play()
                local v152 = New_3.Wheel.Center:GetPropertyChangedSignal("CFrame"):connect(function() -- line: 1348
                    for _, val_10 in pairs(_G.updateFerrisWheel) do
                        local _ = val_10[1].WorldPosition
                        local Parent = val_10[2].Parent.Parent.Parent
                        local New_4 = CFrame.new
                        local P_1 = (val_10[1].Parent.CFrame * CFrame.new(val_10[1].Position)).p
                        local v155 = New_4(
                            P_1,
                            (val_10[1].Parent.CFrame * CFrame.new(val_10[1].Position) - Vector3.new(0, 1, 0)).p
                        )
                        Parent:SetPrimaryPartCFrame(
                            v155 * CFrame.Angles(1.5707963267948966, 1.5707963267948966, 0)
                        )
                    end
                end)
                task.wait(v148)
                v152:Disconnect()
            end)

            return
        end

        if arg78 == "CrateOpening" then
            WeaponSkinsGUI.Visible = true
            task.wait(0.1)
            CrateOpening(...)
            UpdateInventoryStuff()

            return
        end

        local v160

        if arg78 == "UpdateEquip" then
            v160 = UpdateInventoryStuff
            v160()

            return
        end

        if arg78 == "BullAnimationSteering" then
            v160, v146, v148 = ...
            local BullControls = MainScreenGui.BullControls
            BullControls.Visible = true

            if v160 == 1 then
                BullControls.Up.ImageColor3 = Color3.new(1, 0, 0)
                BullControls.Down.ImageColor3 = Color3.new(0, 0, 0)
            elseif v160 == -1 then
                BullControls.Up.ImageColor3 = Color3.new(0, 0, 0)
                BullControls.Down.ImageColor3 = Color3.new(1, 0, 0)
            else
                BullControls.Up.ImageColor3 = Color3.new(0, 0, 0)
                BullControls.Down.ImageColor3 = Color3.new(0, 0, 0)
            end

            if v146 == 1 then
                BullControls.Right.ImageColor3 = Color3.new(1, 0, 0)
                BullControls.Left.ImageColor3 = Color3.new(0, 0, 0)
            elseif v146 == -1 then
                BullControls.Right.ImageColor3 = Color3.new(0, 0, 0)
                BullControls.Left.ImageColor3 = Color3.new(1, 0, 0)
            else
                BullControls.Right.ImageColor3 = Color3.new(0, 0, 0)
                BullControls.Left.ImageColor3 = Color3.new(0, 0, 0)
            end

            if v148.Throttle == 1 then
                local TweenService_8 = game:GetService("TweenService")
                TweenService_8:Create(
                    BullControls.Up,
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear),
                    { Position = UDim2.new(0.5, 0, 0, -10) }
                ):Play()
            elseif v148.Throttle == -1 then
                local TweenService_9 = game:GetService("TweenService")
                TweenService_9:Create(
                    BullControls.Down,
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear),
                    { Position = UDim2.new(0.5, 0, 1, 10) }
                ):Play()
            else
                local TweenService_10 = game:GetService("TweenService")
                TweenService_10:Create(
                    BullControls.Up,
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear),
                    { Position = UDim2.new(0.5, 0, 0, 0) }
                ):Play()
                local TweenService_11 = game:GetService("TweenService")
                TweenService_11:Create(
                    BullControls.Down,
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear),
                    { Position = UDim2.new(0.5, 0, 1, 0) }
                ):Play()
            end

            if v148.Steer == 1 then
                local TweenService_12 = game:GetService("TweenService")
                TweenService_12:Create(
                    BullControls.Right,
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear),
                    { Position = UDim2.new(1, 10, 0.5, 0) }
                ):Play()
            elseif v148.Steer == -1 then
                local TweenService_13 = game:GetService("TweenService")
                TweenService_13:Create(
                    BullControls.Left,
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear),
                    { Position = UDim2.new(0, -10, 0.5, 0) }
                ):Play()
            else
                local TweenService_14 = game:GetService("TweenService")
                TweenService_14:Create(
                    BullControls.Right,
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear),
                    { Position = UDim2.new(1, 0, 0.5, 0) }
                ):Play()
                local TweenService_15 = game:GetService("TweenService")
                TweenService_15:Create(
                    BullControls.Left,
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear),
                    { Position = UDim2.new(0, 0, 0.5, 0) }
                ):Play()
            end

            if _G.updateBullAnimation == false then
                _G.updateBullAnimation = true

                repeat
                    wait(0.1)
                until game.Players.LocalPlayer.Character.Humanoid.Sit == false

                _G.updateBullAnimation = false
                BullControls.Visible = false

                return
            end
        elseif arg78 == "GhostVisible" then
            local v202 = _G.Halloween

            if v202 ~= true then
                return
            end

            v202, v146 = ...

            if v202 == v5.Name then
                return
            end

            local v204 = game.ReplicatedStorage.OctoberS:Clone()
            local New_13 = CFrame.new(v146)
            local Angles = CFrame.Angles(0, math.random() * 3.141592653589793 * 2, 0)
            v204:SetPrimaryPartCFrame(New_13 * Angles)
            local t_34 = {}

            for _, val_11 in pairs(v204:GetDescendants()) do
                if val_11:IsA("BasePart") then
                    table.insert(t_34, { val_11, val_11.Transparency })
                    val_11.Transparency = 1
                    val_11.CanCollide = false
                    val_11.Anchored = true
                end
            end

            local t_36 = {
                "rbxassetid://6552916415",
                "rbxassetid://3061643137",
                "rbxassetid://1586343289",
                "rbxassetid://2094629128"
            }
            local ContentProvider = game:GetService("ContentProvider")
            local v212 = #t_36
            ContentProvider:PreloadAsync(t_36, function() -- line: 1460
                -- upvalues:
                --  [1] v212 (ref)

                v212 -= 1
            end)
            local v213

            repeat
                wait()
                v213 = 0
            until v212 <= v213

            local v214 = false
            v204.Ghost.PrimaryPart.Touched:connect(function(otherPart: BasePart) -- line: 1470
                -- upvalues:
                --  [1] v214 (ref)
                --  [2] v5 (ref)
                --  [3] t_34 (copy)
                --  [4] v204 (copy)
                --  [5] t_36 (copy)
                --  [6] MainScreenGui (ref)

                if v214 == false and otherPart:IsDescendantOf(v5) then
                    v214 = true

                    for _, val_12 in pairs(t_34) do
                        val_12[1].Transparency = val_12[2]

                        if val_12[1].Name == "CONE" then
                            game:GetService("TweenService"):Create(
                                val_12[1],
                                TweenInfo.new(15, Enum.EasingStyle.Linear),
                                { Size = val_12[1].Size * Vector3.new(0, 1, 0), Transparency = 1 }
                            ):Play()
                        else
                            game:GetService("TweenService"):Create(
                                val_12[1],
                                TweenInfo.new(10, Enum.EasingStyle.Linear),
                                {
                                    CFrame = val_12[1].CFrame + Vector3.new(0, 50, 0),
                                    Transparency = 1
                                }
                            ):Play()
                        end
                    end

                    game:GetService("Debris"):AddItem(v204, 20)
                    game.ReplicatedStorage.OctoberS["INITIALJS" .. math.random(1, 3)]:Play()
                    local ImageLabel = Instance.new("ImageLabel")
                    ImageLabel.Image = t_36[math.random(#t_36)]
                    ImageLabel.BackgroundTransparency = 1
                    ImageLabel.Size = UDim2.new(1, 0, 1, 0)
                    ImageLabel.Parent = MainScreenGui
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
            v204.Parent = workspace.Ignored
            game:GetService("Debris"):AddItem(v204, 120)

            return
        else
            if arg78 == "UpdateWinner" then
                local v218 = ...
                local Winner_1 = MainScreenGui.Winner
                Winner_1.Visible = true
                local v221, _ = game.Players:GetUserThumbnailAsync(
                    v218.UserId,
                    Enum.ThumbnailType.HeadShot,
                    Enum.ThumbnailSize.Size420x420
                )
                Winner_1.WinnerIcon.Image = v221
                local WinnerIcon_1 = Winner_1.WinnerIcon.WinnerName
                WinnerIcon_1.Text = v218.Name .. " has won!"

                return
            end

            if arg78 == "updateCrewStuff" then
                updateCrewStuff()

                return
            end

            if arg78 == "FLAG_LOCATION" then
                local v224 = ...

                if _G.FLAGLOCATION == nil then
                    _G.FLAGLOCATION = {}
                end

                if _G.FLAGLOCATION[v224] ~= true then
                    _G.FLAGLOCATION[v224] = true

                    repeat
                        if (v5.HumanoidRootPart.Position - v224.Main.Position).magnitude > 0 then
                            local v230 = game:GetService("ReplicatedStorage").DotGui:Clone()
                            local Dot = v230.Dot
                            local Wedge = v224.Wedge.Color
                            Dot.ImageColor3 = Wedge
                            v230.Enabled = true
                            v230.Active = true
                            v230.Parent = v224.Main
                            local v233 = game:GetService("TweenService")
                            local tweenInfo_18 = TweenInfo.new(1, Enum.EasingStyle.Linear)
                            local t_40 = { Size = nil }
                            local New_14 = UDim2.new(0, 1, 0, 1)
                            t_40.Size = New_14
                            v233 = v233:Create(v230, tweenInfo_18, t_40)
                            v233:Play()
                            game:GetService("Debris"):AddItem(v230, 1)
                        end

                        task.wait(1.5)
                    until v224.Main.Anchored == true

                    _G.FLAGLOCATION[v224] = false

                    return
                end

                local v248, v250

                if arg78 == "BAGGED" then
                    local New_15 = Instance.new("TextLabel")
                    New_15.AnchorPoint = Vector2.new(0.5, 0)
                    New_15.Position = UDim2.new(0.5, 0, 0.5, 0)
                    New_15.BackgroundTransparency = 1
                    New_15.Text = ... .. " bagged you"
                    New_15.TextColor3 = Color3.new(1, 0, 0)
                    New_15.TextSize = 35
                    New_15.Font = Enum.Font.SourceSans
                    New_15.Parent = MainScreenGui
                    wait(1)
                    v248 = game:GetService("TweenService")
                    v248:Create(
                        New_15,
                        TweenInfo.new(1, Enum.EasingStyle.Linear),
                        { TextTransparency = 1 }
                    ):Play()
                    v250 = 1
                    wait(v250)
                    New_15:Destroy()

                    return
                end

                if arg78 == "ExplodeRadius" then
                    v248, v250 = ...

                    for _ = 1, 15 do
                        if v250 >= (v5.LowerTorso.Position - v248).magnitude then
                            local v255 = (1 - (v5.LowerTorso.Position - v248).magnitude / v250) * 2
                            local Humanoid_10 = v5.Humanoid
                            local v257 = v255 * math.random()
                            Humanoid_10.CameraOffset = Vector3.new(
                                v257,
                                v255 * math.random(),
                                v255 * math.random()
                            )
                        end

                        task.wait()
                    end

                    local Humanoid_11 = v5.Humanoid
                    Humanoid_11.CameraOffset = Vector3.new(0, 0, 0)

                    return
                end

                local New_16, animationTrack_5

                if arg78 == "FLASHBANG" then
                    local FBAnimation = script.FBAnimation
                    animationTrack_5 = v5.Humanoid:LoadAnimation(FBAnimation)
                    animationTrack_5:Play(0.100000001, 1, 0.5)
                    New_16 = Instance.new("Sound")
                    New_16.SoundId = "rbxassetid://94067580056780"
                    New_16.Volume = 0.25
                    New_16.Parent = script
                    New_16:Play()
                    local New_17 = Instance.new("Frame")
                    New_17.Visible = true
                    New_17.Size = UDim2.new(1, 0, 1, 0)
                    New_17.Name = "whiteScreen"
                    New_17.BackgroundColor3 = Color3.new(1, 1, 1)
                    New_17.BorderSizePixel = 0
                    New_17.BackgroundTransparency = 1
                    New_17.Parent = MainScreenGui
                    game:GetService("TweenService"):Create(
                        New_17,
                        TweenInfo.new(0.5, Enum.EasingStyle.Elastic),
                        { BackgroundTransparency = 0 }
                    ):Play()
                    wait(3)
                    game:GetService("TweenService"):Create(
                        New_17,
                        TweenInfo.new(5, Enum.EasingStyle.Linear),
                        { BackgroundTransparency = 1 }
                    ):Play()
                    wait(5)
                    animationTrack_5:Stop()
                    New_16:Destroy()
                    New_17:Destroy()

                    return
                end

                if arg78 == "AddSelectionToItem" then
                    animationTrack_5, New_16 = ...

                    if animationTrack_5 then
                        if New_16:FindFirstChild("SelectionBox") == nil then
                            local New_20 = Instance.new("SelectionBox")
                            New_20.Name = "SelectionBox"
                            New_20.LineThickness = 0.02
                            New_20.Color3 = BrickColor.Green().Color
                            New_20.SurfaceTransparency = 0.75
                            New_20.SurfaceColor3 = BrickColor.Green().Color
                            New_20.Adornee = New_16
                            New_20.Parent = New_16
                            local New_21 = Instance.new("BillboardGui")
                            New_21.Name = "BillboardGui"
                            New_21.AlwaysOnTop = true
                            New_21.Size = UDim2.new(3, 0, 3, 0)
                            local TextLabel_1 = Instance.new("TextLabel")
                            TextLabel_1.BackgroundTransparency = 1
                            TextLabel_1.TextScaled = true
                            TextLabel_1.Size = UDim2.new(1, 0, 1, 0)
                            local v281 = MainModule_m.AddComma(New_16.Price.Value)
                            TextLabel_1.Text = "$" .. v281
                            TextLabel_1.Font = Enum.Font.GothamBold
                            TextLabel_1.TextStrokeColor3 = Color3.new(0, 0, 0)
                            TextLabel_1.TextStrokeTransparency = 0
                            TextLabel_1.TextColor3 = BrickColor.Green().Color
                            TextLabel_1.Parent = New_21
                            New_21.Parent = New_16

                            return
                        end
                    elseif New_16:FindFirstChild("SelectionBox") then
                        New_16.SelectionBox:Destroy()
                        New_16.BillboardGui:Destroy()

                        return
                    end
                elseif arg78 == "SelectionBoxAdd" then
                    animationTrack_5, New_16 = ...

                    if New_16 then
                        local v284 = animationTrack_5:FindFirstChild("SelectionBox")

                        if v284 == nil then
                            v284 = false

                            if animationTrack_5.Parent.Name ~= "Apartment" then
                                v284 = true
                                local BillboardGui_1 = Instance.new("BillboardGui")
                                BillboardGui_1.Name = "BillboardGui"
                                BillboardGui_1.AlwaysOnTop = true
                                BillboardGui_1.Size = UDim2.new(3, 0, 3, 0)
                                local TextLabel_2 = Instance.new("TextLabel")
                                TextLabel_2.BackgroundTransparency = 1
                                TextLabel_2.TextScaled = true
                                local New_22 = UDim2.new(1, 0, 1, 0)
                                TextLabel_2.Size = New_22
                                local Parent_1 = animationTrack_5.Parent.Name
                                TextLabel_2.Text = Parent_1 .. "'s House"
                                TextLabel_2.Font = Enum.Font.SourceSansItalic
                                local New_23 = Color3.new(1, 1, 1)
                                TextLabel_2.TextColor3 = New_23
                                TextLabel_2.Parent = BillboardGui_1
                                BillboardGui_1.Parent = animationTrack_5
                            else
                                local BillboardGui_2 = Instance.new("BillboardGui")
                                BillboardGui_2.Name = "BillboardGui"
                                BillboardGui_2.AlwaysOnTop = true
                                BillboardGui_2.Size = UDim2.new(3, 0, 3, 0)
                                local TextLabel_3 = Instance.new("TextLabel")
                                TextLabel_3.BackgroundTransparency = 1
                                TextLabel_3.TextScaled = true
                                local New_24 = UDim2.new(1, 0, 1, 0)
                                TextLabel_3.Size = New_24
                                TextLabel_3.Text = "Rent FREE"
                                TextLabel_3.Font = Enum.Font.GothamBold
                                local New_25 = Color3.new(0, 0, 0)
                                TextLabel_3.TextStrokeColor3 = New_25
                                TextLabel_3.TextStrokeTransparency = 0
                                local Green = BrickColor.Green().Color
                                TextLabel_3.TextColor3 = Green
                                TextLabel_3.Parent = BillboardGui_2
                                BillboardGui_2.Parent = animationTrack_5
                            end

                            local SelectionBox_3 = Instance.new("SelectionBox")
                            SelectionBox_3.Name = "SelectionBox"
                            SelectionBox_3.LineThickness = 0.02
                            SelectionBox_3.Color3 = v284 and BrickColor.Red().Color or BrickColor.Green().Color
                            SelectionBox_3.SurfaceTransparency = 0.75
                            SelectionBox_3.SurfaceColor3 = v284 and BrickColor.Red().Color or BrickColor.Green().Color
                            SelectionBox_3.Adornee = animationTrack_5
                            SelectionBox_3.Parent = animationTrack_5

                            return
                        end
                    else
                        if animationTrack_5:FindFirstChild("SelectionBox") then
                            animationTrack_5.SelectionBox:Destroy()
                        end

                        if animationTrack_5:FindFirstChild("BillboardGui") then
                            animationTrack_5.BillboardGui:Destroy()

                            return
                        end
                    end
                else
                    if arg78 == "ReportSent" then
                        local ReportSENTED_TextLabel = Instance.new("TextLabel")
                        ReportSENTED_TextLabel.Text = "Report sent!"
                        ReportSENTED_TextLabel.Name = "Report SENTED!"
                        local Red = BrickColor.Red().Color
                        ReportSENTED_TextLabel.BackgroundColor3 = Red
                        local New_26 = UDim2.new(0.3, 0, 0.1, 0)
                        ReportSENTED_TextLabel.Size = New_26
                        ReportSENTED_TextLabel.TextScaled = true
                        local New_27 = UDim2.new(0.5, 0, 0.5, 0)
                        ReportSENTED_TextLabel.Position = New_27
                        local New_28 = Vector2.new(0.5, 0.5)
                        ReportSENTED_TextLabel.AnchorPoint = New_28
                        ReportSENTED_TextLabel.Parent = MainScreenGui
                        game:GetService("TweenService"):Create(
                            ReportSENTED_TextLabel,
                            TweenInfo.new(1),
                            { BackgroundTransparency = 1 }
                        ):Play()
                        wait(1)
                        ReportSENTED_TextLabel:Destroy()

                        return
                    end

                    if arg78 == "CheckPlayerClose" then
                        if _G.GUN_COMBAT_TOGGLE then
                            local Players_2 = workspace.Players

                            for _, val_13 in pairs(Players_2:GetChildren()) do
                                local v322 = v5
                                local Humanoid_8 = val_13:FindFirstChild("Humanoid")
                                local Humanoid_9 = val_13.Humanoid.Health
                                local UpperTorso_1 = val_13:FindFirstChild("UpperTorso")
                                local Magnitude = (val_13.UpperTorso.Position - v5.UpperTorso.Position).magnitude

                                if val_13 ~= v322 and Humanoid_8 and Humanoid_9 > 0 and UpperTorso_1 and Magnitude < 5 then
                                    MainEvent_2:FireServer("GunCombatToggle", true)

                                    return
                                end
                            end

                            MainEvent_2:FireServer("GunCombatToggle", false)

                            return
                        end

                        MainEvent_2:FireServer("GunCombatToggle", false)

                        return
                    end
                end
            end
        end
    end)
    MainScreenGui:WaitForChild("GunCombatToggle")

    if _G.GUN_COMBAT_TOGGLE then
        MainScreenGui.GunCombatToggle.BackgroundColor3 = Color3.fromRGB(176, 255, 102)
    else
        MainScreenGui.GunCombatToggle.BackgroundColor3 = Color3.fromRGB(255, 108, 89)
    end

    MainScreenGui.GunCombatToggle.MouseButton1Click:connect(function() -- line: 1737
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
    v5.ChildAdded:connect(function(child_27: Instance) -- line: 1746
        -- upvalues:
        --  [1] MainModule_m (copy)
        --  [2] v5 (copy)
        --  [3] MainScreenGui (copy)

        if child_27:IsA("Tool") then
            local v329 = MainModule_m.GunHold(v5)

            if v329 then
                for _, val_14 in pairs(MainScreenGui.AmmoFrame.Frame:GetChildren()) do
                    if val_14:IsA("ImageLabel") then
                        val_14:Destroy()
                    end
                end

                local MaxAmmo = v329[1].MaxAmmo

                for index_5 = 1, MaxAmmo.Value do
                    local v331 = game:GetService("ReplicatedStorage").AmmoG:Clone()
                    v331.Name = MaxAmmo.Value + 1 - index_5
                    v331.Parent = MainScreenGui.AmmoFrame.Frame
                end
            end
        end
    end)
    RunService_1:BindToRenderStep("GunAmmo", Enum.RenderPriority.Last.Value - 1, function() -- line: 1764
        -- upvalues:
        --  [1] MainModule_m (copy)
        --  [2] v5 (copy)
        --  [3] MainScreenGui (copy)

        local v333 = MainModule_m.GunHold(v5)

        if v333 then
            if MainScreenGui.AmmoFrame.Visible == false then
                MainScreenGui.AmmoFrame.Visible = true
            end

            if v333[1] then
                local Value_2 = v333[1].Ammo.Value
                MainScreenGui.AmmoFrame.AmmoText.Text = "\226\136\158"

                for index_6 = 1, v333[1].MaxAmmo.Value do
                    if Value_2 >= index_6 then
                        MainScreenGui.AmmoFrame.Frame[tostring(index_6)].ImageColor3 = Color3.fromRGB(
                            255,
                            255,
                            255
                        )
                    else
                        MainScreenGui.AmmoFrame.Frame[tostring(index_6)].ImageColor3 = Color3.fromRGB(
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
    v5:WaitForChild("Humanoid")
    local t_42 = { Timer = tick(), Time = 0 }
    local v336 = false
    v5.Humanoid.Jumping:connect(function() -- line: 1793
        -- upvalues:
        --  [1] t_42 (copy)
        --  [2] v336 (ref)

        if tick() - t_42.Timer > 2 then
            t_42.Time = 0
        end

        t_42.Time += 1
        t_42.Timer = tick()

        if t_42.Time > 4 and v336 == false then
            v336 = true
            wait(1.5)
            v336 = false
        end
    end)

    local function u34(arg81, arg82) -- line: 1805
        -- upvalues:
        --  [1] LocalPlayer_1 (copy)
        --  [2] MainScreenGui (copy)
        --  [3] mouse_1 (copy)
        --  [4] animationTrack (copy)

        if LocalPlayer_1.DataFolder.CursorImage.Value ~= "" then
            MainScreenGui.Aim.CursorImage.Image = ("rbxthumb://type=Asset&id=%s&w=420&h=420"):format(
                LocalPlayer_1.DataFolder.CursorImage.Value
            )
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

        if arg81 then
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
                MainScreenGui.Aim.Position = UDim2.new(0, mouse_1.x, 0, mouse_1.y)
            else
                MainScreenGui.Aim.Position = UDim2.new(0.5, 0, 0.5, -19)
            end

            mouse_1.Icon = "rbxassetid://33410686"

            if not animationTrack.IsPlaying then
                animationTrack:Play()

                return
            end
        else
            _G.Aimed = false
            MainScreenGui.Aim.Visible = if not arg82 then false else true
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
                MainScreenGui.Aim.Position = UDim2.new(0, mouse_1.x, 0, mouse_1.y)
            else
                MainScreenGui.Aim.Position = UDim2.new(0.5, 0, 0.5, -19)
            end

            mouse_1.Icon = if not arg82 then "" else "rbxassetid://33410686"

            if animationTrack.IsPlaying then
                animationTrack:Stop()
                _G.UpdateAimed(false)
            end
        end
    end

    function CursorImageCheck() -- line: 1875
        return (tonumber(nil))
    end

    local MarketplaceService_2 = game:GetService("MarketplaceService")
    local Settings = MainScreenGui:WaitForChild("Crew"):WaitForChild("Settings")

    function findImageDecal(arg83) -- line: 1882
        -- upvalues:
        --  [1] MarketplaceService_2 (copy)

        local v340 = nil
        local v341 = arg83
        pcall(function() -- line: 1885
            -- upvalues:
            --  [1] v340 (ref)
            --  [2] MarketplaceService_2 (ref)
            --  [3] v341 (ref)

            v340 = MarketplaceService_2:GetProductInfo(v341)
        end)

        if not v340 then
            return false
        end

        local v344

        while true do
            if not (arg83 - v341 < 20) then
                break
            end

            v344 = nil
            pcall(function() -- line: 1897
                -- upvalues:
                --  [1] v344 (ref)
                --  [2] MarketplaceService_2 (ref)
                --  [3] v341 (ref)

                v344 = MarketplaceService_2:GetProductInfo(v341)
            end)

            if v344 and v344.AssetTypeId == 1 and v344.Creator.Id == v344.Creator.Id then
                return arg83
            end

            v341 -= 1

            if (arg83 - v341) % 25 == 0 then
                task.wait()
            end
        end

        return false
    end

    do
        local v346 = false

        local function u114(arg84) -- line: 1917
            -- upvalues:
            --  [1] Settings (copy)
            --  [2] MainEvent_2 (copy)

            if arg84 and tonumber(arg84) and arg84 ~= "no cursor" and arg84 ~= nil and arg84 ~= 0 then
                Settings.ScrollingFrame.Gameplay.Cursor.bg.TextBox.Text = arg84
                MainEvent_2:FireServer("UpdateCursorImage", arg84)

                return
            end

            MainEvent_2:FireServer("UpdateCursorImage", "")
            Settings.ScrollingFrame.Gameplay.Cursor.bg.TextBox.Text = "Enter a valid Image-ID"
        end

        Settings.ScrollingFrame.Gameplay.Cursor.bg.TextBox.FocusLost:Connect(function() -- line: 1929
            -- upvalues:
            --  [1] v346 (ref)
            --  [2] Settings (copy)
            --  [3] u114 (copy)
            --  [4] MainEvent_2 (copy)

            if v346 == false then
                v346 = true
                Settings.ScrollingFrame.Gameplay.Cursor.bg.TextBox.Active = false
                Settings.ScrollingFrame.Gameplay.Cursor.bg.TextBox.TextEditable = false
                local Text = Settings.ScrollingFrame.Gameplay.Cursor.bg.TextBox.Text
                Settings.ScrollingFrame.Gameplay.Cursor.bg.TextBox.Text = "Searching: " .. Text

                if tonumber(Text) then
                    u114((findImageDecal((tonumber(Text)))))
                else
                    MainEvent_2:FireServer("UpdateCursorImage", "")
                    Settings.ScrollingFrame.Gameplay.Cursor.bg.TextBox.Text = "Enter a valid Image-ID"
                end

                Settings.ScrollingFrame.Gameplay.Cursor.bg.TextBox.Active = true
                Settings.ScrollingFrame.Gameplay.Cursor.bg.TextBox.TextEditable = true
                v346 = false
            end
        end)
    end
    Settings.Close.Activated:Connect(function() -- line: 1948
        -- upvalues:
        --  [1] Settings (copy)

        Settings.Visible = false
    end)
    MainScreenGui.KeybindEditor.Close.Activated:Connect(function() -- line: 1952
        -- upvalues:
        --  [1] MainScreenGui (copy)
        --  [2] Settings (copy)

        MainScreenGui.KeybindEditor.Visible = false
        Settings.Visible = not Settings.Visible
    end)
    local v349 = false
    tick()
    local _ = {}
    MainScreenGui.Bar.Armor.bar.Size = UDim2.new(
        BodyEffects.Armor.Value / game:GetService("ReplicatedStorage").MaxArmor.Value * 0.95,
        0,
        0.83,
        0
    )
    v5.Humanoid:GetPropertyChangedSignal("Health"):Connect(function() -- line: 1966
        -- upvalues:
        --  [1] TweenService (copy)
        --  [2] MainScreenGui (copy)
        --  [3] v5 (copy)

        TweenService:Create(
            MainScreenGui.Bar.HP.bar,
            TweenInfo.new(0.45),
            { Size = UDim2.new(v5.Humanoid.Health / v5.Humanoid.MaxHealth * 0.95, 0, 0.83, 0) }
        ):Play()
    end)
    BodyEffects.Armor.Changed:Connect(function() -- line: 1969
        -- upvalues:
        --  [1] TweenService (copy)
        --  [2] MainScreenGui (copy)
        --  [3] BodyEffects (copy)

        local v351 = TweenService
        local Bar_2 = MainScreenGui.Bar.Armor.bar
        local tweenInfo_22 = TweenInfo.new(0.45)
        v351:Create(
            Bar_2,
            tweenInfo_22,
            {
                Size = UDim2.new(
                    BodyEffects.Armor.Value / game:GetService("ReplicatedStorage").MaxArmor.Value * 0.95,
                    0,
                    0.83,
                    0
                )
            }
        ):Play()
    end)
    RunService_1.Heartbeat:connect(function() -- line: 1973
        -- upvalues:
        --  [1] BodyEffects (copy)
        --  [2] v71 (ref)
        --  [3] v5 (copy)
        --  [4] v59 (ref)
        --  [5] v83 (ref)
        --  [6] MainModule_m (copy)
        --  [7] v336 (ref)
        --  [8] MainScreenGui (copy)
        --  [9] LocalPlayer_1 (copy)
        --  [10] ReplicatedStorage_1 (copy)
        --  [11] animationTrack_4 (copy)
        --  [12] v107 (ref)
        --  [13] CombatLog (copy)
        --  [14] v109 (ref)
        --  [15] TweenService (copy)
        --  [16] v108 (ref)
        --  [17] CurrentCamera_1 (copy)
        --  [18] mouse_1 (copy)
        --  [19] MainEvent_2 (copy)
        --  [20] v349 (ref)
        --  [21] v62 (ref)
        --  [22] u34 (copy)

        pcall(function() -- line: 1974
            -- upvalues:
            --  [1] BodyEffects (ref)
            --  [2] v71 (ref)
            --  [3] v5 (ref)
            --  [4] v59 (ref)
            --  [5] v83 (ref)
            --  [6] MainModule_m (ref)
            --  [7] v336 (ref)
            --  [8] MainScreenGui (ref)
            --  [9] LocalPlayer_1 (ref)
            --  [10] ReplicatedStorage_1 (ref)
            --  [11] animationTrack_4 (ref)
            --  [12] v107 (ref)
            --  [13] CombatLog (ref)
            --  [14] v109 (ref)
            --  [15] TweenService (ref)
            --  [16] v108 (ref)
            --  [17] CurrentCamera_1 (ref)
            --  [18] mouse_1 (ref)
            --  [19] MainEvent_2 (ref)
            --  [20] v349 (ref)
            --  [21] v62 (ref)
            --  [22] u34 (ref)

            local v352 = 16
            local v353 = 50

            if BodyEffects.Movement:findFirstChild("SuperSpeed") then
                v352 = 70
            end

            if BodyEffects.Movement:findFirstChild("FasterSpeed") then
                v352 = 28
            end

            if BodyEffects.Movement:findFirstChild("KatanaWalk") then
                v352 = 34
            end

            if BodyEffects.Movement:findFirstChild("SpeedBoost") then
                v352 = 18
            end

            if BodyEffects.Movement:findFirstChild("HamonSpeed") then
                v352 = 40
            end

            if BodyEffects.Movement:findFirstChild("KnifeSpeed") then
                v352 = 20
                v353 = 57
            end

            if BodyEffects.Movement:findFirstChild("HighJump") then
                v353 = 75
            end

            if v71 or v5.Head:FindFirstChild("GOT_PEPPER_SPRAY") then
                v352 *= 0.4
            end

            if
                not v71
                and v59
                and v5.Humanoid.Health > 55
                and v5.Humanoid.MoveDirection.magnitude > 0
                and BodyEffects["K.O"].Value == false
                and BodyEffects.Movement:FindFirstChild("NoWalkSpeed") == nil
                and BodyEffects.Movement:FindFirstChild("ReduceWalk") == nil
                and BodyEffects.Movement:FindFirstChild("NoJumping") == nil
                and BodyEffects:FindFirstChild("Block") == nil
            then
                if not (if BodyEffects:findFirstChild("Symbiote") and BodyEffects.Symbiote.Value == false then true else false) then
                    v352 += 6

                    if BodyEffects.Movement:findFirstChild("SuperSpeed") then
                        v352 += 30
                    end

                    if BodyEffects.Movement:findFirstChild("FasterSpeed") then
                        v352 += 9
                    end

                    if BodyEffects.Movement:findFirstChild("HamonSpeed") then
                        v352 += 12
                    end

                    if BodyEffects.Movement:findFirstChild("FastSprint") then
                        v352 += 9
                    end

                    if BodyEffects.Movement:findFirstChild("KatanaWalk") then
                        v352 += 8
                    end

                    if BodyEffects.Movement:findFirstChild("SpeedBoost") then
                        v352 += 1
                    end
                end
            end

            if v83 and MainModule_m.GunHold(v5) then
                v5:FindFirstChildOfClass("Tool"):Activate()
            end

            if BodyEffects:FindFirstChild("Block") then
                v352 = 5
            end

            if BodyEffects["K.O"].Value == true or BodyEffects.Movement:FindFirstChild(
                "NoWalkSpeed"
            ) then
                v352 = 0
            end

            if BodyEffects.Movement:FindFirstChild("HulkJump") then
                v353 = 90
            end

            if BodyEffects["K.O"].Value == true or BodyEffects.Movement:FindFirstChild("NoJumping") or v336 then
                v353 = 0
            end

            if BodyEffects.Movement:FindFirstChild("ReduceWalk") or BodyEffects.Reload.Value == true then
                v352 -= 5
            end

            local maximum = math.max(0, v352)
            _G.CurrentWS = maximum
            v5.Humanoid.WalkSpeed = maximum
            v5.Humanoid.JumpPower = math.max(0, v353)
            MainScreenGui.Bar.HP.Amount.Text = math.floor(v5.Humanoid.Health) .. "/" .. math.floor(
                v5.Humanoid.MaxHealth
            )

            if LocalPlayer_1.DataFolder.Information.ArmorSave.Value > 0 then
                MainScreenGui.Bar.Armor.Amount.Text = math.floor(
                    LocalPlayer_1.DataFolder.Information.ArmorSave.Value
                ) .. "/" .. math.floor(ReplicatedStorage_1.MaxArmor.Value)
            else
                MainScreenGui.Bar.Armor.Amount.Text = math.floor(BodyEffects.Armor.Value) .. "/" .. math.floor(
                    ReplicatedStorage_1.MaxArmor.Value
                )
            end

            if v71 then
                if not animationTrack_4.IsPlaying then
                    animationTrack_4:Play()
                end

                if v5.Humanoid.MoveDirection.magnitude > 0 then
                    animationTrack_4:AdjustSpeed(1)
                else
                    animationTrack_4:AdjustSpeed(0)
                end
            elseif animationTrack_4.IsPlaying then
                animationTrack_4:Stop()
            end

            if v107 ~= 0 then
                CombatLog.Visible = true

                if v109 == false then
                    task.spawn(function() -- line: 2076
                        -- upvalues:
                        --  [1] v109 (ref)
                        --  [2] TweenService (ref)
                        --  [3] CombatLog (ref)

                        v109 = false
                        local tweenInfo_23 = TweenInfo.new(
                            0.7,
                            Enum.EasingStyle.Sine,
                            Enum.EasingDirection.InOut
                        )
                        local v355 = TweenService:Create(
                            CombatLog,
                            tweenInfo_23,
                            { TextTransparency = 1 }
                        )
                        local v356 = TweenService:Create(
                            CombatLog.UIStroke,
                            tweenInfo_23,
                            { Transparency = 1 }
                        )
                        local v357 = TweenService:Create(
                            CombatLog,
                            tweenInfo_23,
                            { TextTransparency = 0 }
                        )
                        local v358 = TweenService:Create(
                            CombatLog.UIStroke,
                            tweenInfo_23,
                            { Transparency = 0 }
                        )
                        v355:Play()
                        v356:Play()
                        v355.Completed:Wait()
                        v357:Play()
                        v358:Play()
                        v357.Completed:Wait()
                        v109 = false
                    end)
                end

                if BodyEffects.Dead.Value == true then
                    v107 = 0
                end

                if v108 == false then
                    task.spawn(function() -- line: 2102
                        -- upvalues:
                        --  [1] v108 (ref)
                        --  [2] v107 (ref)

                        v108 = true
                        v107 -= 0.3
                        wait(1)
                        v108 = false
                    end)
                end
            elseif CombatLog.Visible == true then
                CombatLog.Visible = false
            end

            local v359 = MainModule_m.GunHold(v5)
            _G.HoldGunBool = v359

            if v359 and BodyEffects:FindFirstChild("Block") == nil then
                v353 = if not _G.MobileShiftLock then mouse_1.Hit.p else CurrentCamera_1.CFrame.p + CurrentCamera_1.CFrame.LookVector * 60
                MainEvent_2:FireServer("UpdateMousePos", v353)

                if MainModule_m.IsMobile() then
                    MainScreenGui.ShootButton.Visible = true

                    if v349 == false then
                        v349 = true
                        game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
                    end
                end

                if v62 then
                    u34(true, nil)
                else
                    u34(false, true)
                end

                MainScreenGui.GunCombatToggle.Visible = false
            else
                if os.clock() - (_G.AimSendT or 0) > 0.03 then
                    _G.AimSendT = os.clock()
                    MainEvent_2:FireServer(
                        "UpdateMousePos",
                        _G.MobileShiftLock and CurrentCamera_1.CFrame.p + CurrentCamera_1.CFrame.LookVector * 60 or mouse_1.Hit.p
                    )
                end

                MainScreenGui.ShootButton.Visible = false
                MainScreenGui.GunCombatToggle.Visible = false

                if v349 then
                    v349 = false
                    game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true)
                end

                u34(false)
            end

            if LocalPlayer_1.DataFolder.Information.Jail.Value == 1 then
                return
            end

            if MainModule_m.IsMobile() then
                if
                    v5:FindFirstChild("Combat")
                    or v5:FindFirstChild("[Pitchfork]")
                    or v5:FindFirstChild("[Knife]")
                    or v5:FindFirstChild("katana")
                    or v5:FindFirstChild("[Bat]")
                    or v5:FindFirstChild("[Shovel]")
                    or v5:FindFirstChild("[SledgeHammer]")
                    or v5:FindFirstChild("[StopSign]")
                then
                    MainScreenGui.ChargeButton.Visible = true
                else
                    MainScreenGui.ChargeButton.Visible = false
                end

                MainScreenGui.Leaderboard.Visible = false

                if v349 == false then
                    v349 = true
                    game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
                end
            else
                if MainScreenGui.Leaderboard:FindFirstChild("TextButton") then
                    MainScreenGui.Leaderboard.TextButton.Visible = false
                end

                if v349 then
                    v349 = false
                    game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
                end
            end

            if _G.Snowing then
                if _G.SnowingDebug == nil then
                    _G.SnowingDebug = tick()
                end

                local v365 = _G.SnowBlock

                if v365 == nil then
                    v365 = game:GetService("ReplicatedStorage").SnowBlock:Clone()
                    v365.Parent = workspace.Ignored
                    _G.SnowBlock = v365
                end

                v365.CFrame = CFrame.new(CurrentCamera_1.CFrame.p) + Vector3.new(0, 10, 0) + CurrentCamera_1.CFrame.lookVector * Vector3.new(3, 0, 3)

                if tick() - _G.SnowingDebug > 0.8 then
                    v352 = CurrentCamera_1.CFrame.p
                    local v368 = workspace:FindPartOnRayWithWhitelist(
                        Ray.new(Vector3.new(v352.x, 250, v352.z), (Vector3.new(0, v352.y - 250, 0))),
                        { workspace.MAP }
                    )

                    if v368 then
                        if v368.Material ~= Enum.Material.Grass then
                            v365.ParticleEmitter.Enabled = true
                            game.Lighting.SnowBlur.Enabled = true
                        else
                            game.Lighting.SnowBlur.Enabled = true
                            v365.ParticleEmitter.Enabled = true
                        end
                    else
                        game.Lighting.SnowBlur.Enabled = true
                        v365.ParticleEmitter.Enabled = true
                    end

                    _G.SnowingDebug = tick()
                end
            end

            if Main ~= false and CurrentCamera_1:FindFirstChild(Main[1]) == nil then
                local v370 = game:GetService("ReplicatedStorage").HouseItemSale[Main[1]]:Clone()

                for _, val_15 in pairs(v370:GetChildren()) do
                    if val_15:IsA("BasePart") then
                        val_15.CanCollide = false
                    end
                end

                local SelectionBox_5 = Instance.new("SelectionBox")
                SelectionBox_5.Name = "SelectionBox"
                SelectionBox_5.Adornee = v370
                SelectionBox_5.Color3 = BrickColor.Green().Color
                SelectionBox_5.SurfaceColor3 = BrickColor.Green().Color
                SelectionBox_5.SurfaceTransparency = 0.5
                SelectionBox_5.LineThickness = 0.01
                SelectionBox_5.Parent = v370
                v370.Parent = CurrentCamera_1
            end

            if v5:FindFirstChild("[!VIRUS!]") and _G.Coughing ~= true then
                _G.Coughing = true
                MainEvent_2:FireServer("VirusCough")
                delay(10 + math.random(10, 60), function() -- line: 2225
                    _G.Coughing = false
                end)
            end
        end)
    end)
    local v372 = false
    local Inventory_m = require(ReplicatedStorage_1.Inventory)
    local Icon_m = require(ReplicatedStorage_1.Inventory.Icon)
    local HttpService = game:GetService("HttpService")
    local TextService = game:GetService("TextService")
    local SoundService = game:GetService("SoundService")
    local t_47 = {
        Trading = 0,
        ["[Knife]"] = 1,
        ["[Revolver]"] = 2,
        ["[Double-Barrel SG]"] = 3,
        ["[TacticalShotgun]"] = 4,
        ["[Shotgun]"] = 5,
        ["[Stomp Effects]"] = 6,
        ["Blood Effects"] = 7,
        ["Bullet Effects"] = 8,
        ["Streak Tags"] = 9,
        NameTags = 10,
        Emojis = 11,
        Emotes = 12
    }
    local t_48 = {
        Trading = "rbxassetid://130244528768947",
        ["[Knife]"] = "rbxassetid://15508809598",
        ["[TacticalShotgun]"] = "rbxassetid://15508807160",
        ["[Shotgun]"] = "rbxassetid://15508805939",
        ["[Double-Barrel SG]"] = "rbxassetid://102560347663140",
        ["[Revolver]"] = "rbxassetid://133591905030881",
        ["[Flintlock]"] = "rbxassetid://117127611892495"
    }
    local t_49 = {
        free = 1,
        common = 2,
        rare = 3,
        epic = 4,
        legendary = 5,
        mystical = 6,
        mythical = 7,
        exclusive = 8
    }
    local t_50 = {
        ["Bullet Effects"] = true,
        NameTags = true,
        Emojis = true,
        ["Streak Tags"] = true,
        ["[Stomp Effects]"] = true,
        ["RPG Explosion"] = true,
        ["Blood Effects"] = true,
        Emotes = true
    }
    local t_51 = { "Rarity", "Name", "Owned" }
    local t_52 = {
        catOn = Color3.fromRGB(22, 40, 29),
        catOnStroke = Color3.fromRGB(74, 107, 85),
        catOff = Color3.fromRGB(17, 17, 17),
        catOffStroke = Color3.fromRGB(40, 40, 40),
        catHoverStroke = Color3.fromRGB(75, 75, 75),
        chipOn = Color3.fromRGB(255, 255, 255),
        chipOff = Color3.fromRGB(185, 185, 185),
        cardBase = Color3.fromRGB(24, 24, 24),
        cardDark = Color3.fromRGB(10, 10, 10),
        cardStroke = Color3.fromRGB(40, 40, 40),
        green = Color3.fromRGB(61, 220, 132),
        muted = Color3.fromRGB(150, 150, 150),
        soft = Color3.fromRGB(190, 190, 190),
        defaultRarity = Color3.fromRGB(138, 164, 255)
    }
    local Categories = WeaponSkinsGUI.Sidebar.Categories
    local Items = WeaponSkinsGUI.Items
    local TradeContents = WeaponSkinsGUI.TradeContents
    local Templates = WeaponSkinsGUI:WaitForChild("Templates")
    local CategoryTemplate = Templates:WaitForChild("CategoryTemplate")
    local ItemTemplate = Templates:WaitForChild("ItemTemplate")
    local CategoryTitle = WeaponSkinsGUI.CategoryTitle
    local CategoryCount = WeaponSkinsGUI.CategoryCount
    local SearchBox = WeaponSkinsGUI.SearchBox
    local SortButton = WeaponSkinsGUI.SortButton
    local t_177 = {
        All = WeaponSkinsGUI.ChipAll,
        Owned = WeaponSkinsGUI.ChipOwned,
        Locked = WeaponSkinsGUI.ChipLocked
    }
    local t_53 = {
        category = nil,
        filter = "All",
        sort = "Owned",
        search = "",
        cards = {},
        buttons = {},
        built = false,
        generation = 0,
        slots = nil,
        slotsSig = nil
    }
    local v374 = nil

    local _ = function(arg85) --[[ displayName ]] -- line: 2325
        local replacedText_2 = string.gsub(arg85, "^%[", "")
        local replacedText_3 = string.gsub(replacedText_2, "%]$", "")

        return (string.gsub(replacedText_3, "(%l)(%u)", "%1 %2"))
    end

    local _ = function(arg86) --[[ stripRich ]] -- line: 2332
        return (string.gsub(tostring(arg86), "<[^>]+>", ""))
    end

    local function readJson(arg87) -- line: 2336
        -- upvalues:
        --  [1] HttpService (copy)
        --  [2] LocalPlayer_1 (copy)

        local Success, Result = pcall(function() -- line: 2337
            -- upvalues:
            --  [1] HttpService (ref)
            --  [2] LocalPlayer_1 (ref)
            --  [3] arg87 (copy)

            return HttpService:JSONDecode(LocalPlayer_1.DataFolder.Information[arg87].Value)
        end)

        if Success and type(Result) == "table" then
            return Result
        end

        return {}
    end

    local _ = function() --[[ readState ]] -- line: 2346
        -- upvalues:
        --  [1] readJson (copy)

        return readJson("InventoryData"), readJson("EquippedData"), readJson("EquippedEmojis"), (readJson(
            "HasEmojis"
        ))
    end

    local function getOwnership(arg88, arg89, arg90, arg91) -- line: 2350
        -- upvalues:
        --  [1] Inventory_m (copy)
        --  [2] MarketplaceService_1 (copy)
        --  [3] LocalPlayer_1 (copy)

        local v380

        if arg88 == "Emojis" then
            v380 = arg91[arg89] == true

            return v380, nil
        end

        v380 = arg90[arg88]
        local v381

        if arg88 == "Emotes" then
            v381 = v380

            if v381 then
                v381 = v380[arg89]
            end

            local v382 = if v381 ~= true then if type(v381) == "table" then if v381.Unlocked ~= true then (tonumber(
                v381.Amount
            ) or 0) > 0 and true else true else false else true
            v381 = Inventory_m.Emotes and Inventory_m.Emotes[arg89]

            if not v382 and v381 then
                local v383 = v381.GamepassIds or { v381.GamepassId }

                for _, val_16 in ipairs(v383) do
                    if tonumber(val_16) and tonumber(val_16) > 0 then
                        local Success_1, Result_1 = pcall(function() -- line: 2363
                            -- upvalues:
                            --  [1] MarketplaceService_1 (ref)
                            --  [2] LocalPlayer_1 (ref)
                            --  [3] val_16 (copy)

                            return MarketplaceService_1:UserOwnsGamePassAsync(
                                LocalPlayer_1.UserId,
                                (tonumber(val_16))
                            )
                        end)

                        if Success_1 and Result_1 then
                            v382 = true
                            break
                        end
                    end
                end
            end

            return v382, nil
        end

        v381 = v380

        if v381 then
            v381 = v380[arg89]
        end

        if v381 == nil then
            return false, nil
        end

        if type(v381) == "table" then
            local num_3 = tonumber(v381.Amount)

            return num_3 ~= nil and num_3 > 0 or v381.Unlocked == true, num_3
        end

        return v381 == true, nil
    end

    local _ = function(arg92, arg93, arg94, arg95) --[[ isEquipped ]] -- line: 2386
        local v386

        if arg92 == "Emojis" then
            v386 = arg95[arg93] == true

            return v386
        end

        if (arg92 == "NameTags" or arg92 == "Emotes") and type(arg94[arg92]) == "table" then
            v386 = table.find(arg94[arg92], arg93) ~= nil

            return v386
        end

        v386 = arg94[arg92] == arg93

        return v386
    end

    local function categoryCounts(arg96, arg97, arg98) -- line: 2396
        -- upvalues:
        --  [1] Inventory_m (copy)
        --  [2] getOwnership (copy)

        local v387 = 0
        local v388 = 0
        local v389 = Inventory_m[arg96]

        if type(v389) ~= "table" then
            return 0, 0
        end

        for key_22, val_17 in pairs(v389) do
            if type(val_17) == "table" then
                v388 += 1

                if getOwnership(arg96, key_22, arg97, arg98) then
                    v387 += 1
                end
            end
        end

        return v387, v388
    end

    local _ = function(arg99, arg100) --[[ textWidth ]] -- line: 2413
        -- upvalues:
        --  [1] TextService (copy)

        local Success_2, Result_2 = pcall(function() -- line: 2414
            -- upvalues:
            --  [1] arg100 (copy)
            --  [2] arg99 (copy)
            --  [3] TextService (ref)

            local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
            GetTextBoundsParams.Text = arg100
            GetTextBoundsParams.Font = arg99.FontFace
            GetTextBoundsParams.Size = arg99.TextSize
            GetTextBoundsParams.Width = 1000

            return TextService:GetTextBoundsAsync(GetTextBoundsParams)
        end)

        if Success_2 and Result_2 then
            return Result_2.X
        end

        return #arg100 * arg99.TextSize * 0.6
    end

    local _ = function(arg101, arg102) --[[ setHeader ]] -- line: 2428
        -- upvalues:
        --  [1] CategoryTitle (copy)
        --  [2] CategoryCount (copy)
        --  [3] TextService (copy)

        CategoryTitle.Text = arg101
        CategoryCount.Text = arg102
        task.spawn(function() -- line: 2431
            -- upvalues:
            --  [1] CategoryTitle (ref)
            --  [2] arg101 (copy)
            --  [3] TextService (ref)
            --  [4] CategoryCount (ref)

            local v390 = CategoryTitle
            local v391 = arg101
            local Success_3, Result_3 = pcall(function() -- line: 2414
                -- upvalues:
                --  [1] v391 (copy)
                --  [2] v390 (copy)
                --  [3] TextService (ref)

                local GetTextBoundsParams_1 = Instance.new("GetTextBoundsParams")
                GetTextBoundsParams_1.Text = v391
                GetTextBoundsParams_1.Font = v390.FontFace
                GetTextBoundsParams_1.Size = v390.TextSize
                GetTextBoundsParams_1.Width = 1000

                return TextService:GetTextBoundsAsync(GetTextBoundsParams_1)
            end)
            local v393 = math.ceil(
                if Success_3 and Result_3 then Result_3.X else #v391 * v390.TextSize * 0.6
            ) + 4
            CategoryTitle.Size = UDim2.fromOffset(v393, 44)
            CategoryCount.Position = UDim2.fromOffset(v393 + 280 + 10, 37)
        end)
    end

    local function fitScale() -- line: 2438
        -- upvalues:
        --  [1] WeaponSkinsGUI (copy)
        --  [2] Items (copy)
        --  [3] TradeContents (copy)

        local ScreenGui = WeaponSkinsGUI:FindFirstAncestorOfClass("ScreenGui")
        local v396 = ScreenGui and ScreenGui.AbsoluteSize or Vector2.zero

        if v396.X < 1 or v396.Y < 1 then
            local CurrentCamera_2 = workspace.CurrentCamera

            if not CurrentCamera_2 then
                return
            end

            v396 = CurrentCamera_2.ViewportSize
        end

        local UserInputService_2 = game:GetService("UserInputService")
        local v397 = if UserInputService_2.TouchEnabled then not UserInputService_2.KeyboardEnabled or v396.Y < 520 else v396.Y < 520 and true
        local v398, v399

        if v397 then
            v398 = math.clamp(v396.X * 0.78 / 1000, 0.45, 0.68)
            v399 = math.clamp(math.floor(v396.Y * 0.88 / v398), 360, 620)
        else
            v398 = math.clamp(math.min(v396.X * 0.72 / 1000, v396.Y * 0.8 / 620), 0.55, 1)
            v399 = 620
        end

        WeaponSkinsGUI.UIScale.Scale = v398
        WeaponSkinsGUI.Size = UDim2.fromOffset(1000, v399)
        WeaponSkinsGUI.Sidebar.Categories.Size = UDim2.fromOffset(244, v399 - 148)
        WeaponSkinsGUI.Sidebar.CodeBox.Position = UDim2.fromOffset(12, v399 - 64)
        WeaponSkinsGUI.Sidebar.RedeemButton.Position = UDim2.fromOffset(168, v399 - 64)
        Items.Size = UDim2.fromOffset(708, v399 - 152)
        TradeContents.Size = UDim2.fromOffset(700, v399 - 160)
    end

    do
        local ScreenGui_1 = WeaponSkinsGUI:FindFirstAncestorOfClass("ScreenGui")

        if ScreenGui_1 then
            ScreenGui_1:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- line: 2474
                -- upvalues:
                --  [1] WeaponSkinsGUI (copy)
                --  [2] fitScale (copy)

                if WeaponSkinsGUI.Visible then
                    fitScale()
                end
            end)
        end
    end

    local function addViewport(arg103, arg104) -- line: 2482
        -- upvalues:
        --  [1] RunService_1 (copy)

        local Icon = arg103.Icon
        local Viewport_ViewportFrame = Instance.new("ViewportFrame")
        Viewport_ViewportFrame.Name = "Viewport"
        Viewport_ViewportFrame.BackgroundTransparency = 1
        Viewport_ViewportFrame.AnchorPoint = Icon.AnchorPoint
        Viewport_ViewportFrame.Position = Icon.Position
        Viewport_ViewportFrame.Size = UDim2.fromOffset(140, 100)
        Viewport_ViewportFrame.Ambient = Color3.new(1, 1, 1)
        Viewport_ViewportFrame.LightColor = Color3.new(1, 1, 1)
        arg104.Parent = Viewport_ViewportFrame
        local Position_10 = arg104.Position
        local v403 = Vector3.new(0.9, 0.9, 0.9) * arg104.Size.Magnitude * 0.4
        local Camera = Instance.new("Camera")
        Camera.CFrame = CFrame.new(Position_10 + v403, Position_10)
        Camera.Parent = Viewport_ViewportFrame
        Viewport_ViewportFrame.CurrentCamera = Camera
        Viewport_ViewportFrame.Parent = arg103
        Icon.Visible = false
        local v405 = arg104.CFrame:ToObjectSpace(CFrame.new(Position_10 + v403, Position_10))
        local v406 = nil

        local function stop() -- line: 2505
            -- upvalues:
            --  [1] v406 (ref)
            --  [2] Camera (copy)
            --  [3] Position_10 (copy)
            --  [4] v403 (copy)

            if v406 then
                v406:Disconnect()
                v406 = nil
            end

            Camera.CFrame = CFrame.new(Position_10 + v403, Position_10)
        end

        arg103.MouseEnter:Connect(function() -- line: 2512
            -- upvalues:
            --  [1] v406 (ref)
            --  [2] RunService_1 (ref)
            --  [3] Camera (copy)
            --  [4] arg104 (copy)
            --  [5] v405 (copy)

            if v406 then
                return
            end

            v406 = RunService_1.RenderStepped:Connect(function() -- line: 2516
                -- upvalues:
                --  [1] Camera (ref)
                --  [2] arg104 (ref)
                --  [3] v405 (ref)

                Camera.CFrame = Camera.CFrame:Lerp(
                    arg104.CFrame * CFrame.Angles(0, os.clock() * 0.5 % 3.141592653589793 * 2, 0) * v405,
                    0.25
                )
            end)
        end)
        arg103.MouseLeave:Connect(stop)
        arg103.Destroying:Connect(stop)
    end

    local function addEmotePreview(arg105, arg106) -- line: 2524
        -- upvalues:
        --  [1] LocalPlayer_1 (copy)
        --  [2] SoundService (copy)

        local Character = LocalPlayer_1.Character

        if not Character then
            return false
        end

        local Archivable = Character.Archivable
        Character.Archivable = true
        local Success_4, Result_4 = pcall(function() -- line: 2531
            -- upvalues:
            --  [1] Character (copy)

            return Character:Clone()
        end)
        Character.Archivable = Archivable

        if not Success_4 or not Result_4 then
            return false
        end

        local v414

        for _, val_18 in ipairs(Result_4:GetDescendants()) do
            v414 = val_18:IsA("Script")
            v414 = val_18:IsA("LocalScript")
            v414 = val_18:IsA("ModuleScript")
            v414 = val_18:IsA("BillboardGui")

            if v414 or v414 or v414 or v414 then
                val_18:Destroy()
            else
                v414 = val_18:IsA("BasePart")

                if v414 then
                    v414 = false
                    val_18.CanCollide = v414
                    v414 = false
                    val_18.CanTouch = v414
                    v414 = false
                    val_18.CanQuery = v414
                    v414 = true
                    val_18.Massless = v414
                end
            end
        end

        local Humanoid_13 = Result_4:FindFirstChildOfClass("Humanoid")

        if not Humanoid_13 then
            Result_4:Destroy()

            return false
        end

        Humanoid_13.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        Humanoid_13.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
        Humanoid_13.AutoRotate = false
        Humanoid_13.WalkSpeed = 0
        Humanoid_13.JumpPower = 0
        v414 = 0
        local cframe = CFrame.new(0, v414, 0)
        local Angles_2 = CFrame.Angles
        v414 = 0
        Angles_2 = Angles_2(v414, 3.141592653589793, 0)
        Result_4:PivotTo(cframe * Angles_2)
        local Icon_1 = arg105.Icon
        local ViewportFrame_1 = Instance.new("ViewportFrame")
        ViewportFrame_1.Name = "EmotePreview"
        ViewportFrame_1.BackgroundTransparency = 1
        ViewportFrame_1.AnchorPoint = Icon_1.AnchorPoint
        ViewportFrame_1.Position = Icon_1.Position
        ViewportFrame_1.Size = Icon_1.Size
        ViewportFrame_1.Ambient = Color3.fromRGB(200, 200, 200)
        ViewportFrame_1.LightColor = Color3.new(1, 1, 1)
        ViewportFrame_1.LightDirection = Vector3.new(-1, -1, -1)
        local WorldModel = Instance.new("WorldModel")
        WorldModel.Parent = ViewportFrame_1
        Result_4.Parent = WorldModel
        local boundingCFrame, boundingSize = Result_4:GetBoundingBox()
        v414 = boundingCFrame.Position
        local New_32 = Vector3.new(0, boundingSize.Y * 0.12, 0)
        local v427 = v414 + New_32
        local v428 = boundingSize.Y * 0.72
        local v429 = boundingSize.X * 1.6
        v414 = math.max(v428, v429, 3.5)
        local v430 = v414
        v414 = Instance.new("Camera")
        local v432 = v414
        v414 = 38
        v432.FieldOfView = v414
        v414 = CFrame.new
        local New_33 = Vector3.new(0, 0, v430)
        v414 = v414(v427 + New_33, v427)
        v432.CFrame = v414
        v432.Parent = ViewportFrame_1
        ViewportFrame_1.CurrentCamera = v432
        ViewportFrame_1.Parent = arg105
        v414 = false
        Icon_1.Visible = v414
        v414 = arg105.EmojiText
        v414.Visible = false
        local v438 = Humanoid_13:FindFirstChildOfClass("Animator")

        if not v438 then
            v438 = Instance.new
            v414 = "Animator"
            v438 = v438(v414)
        end

        v438.Parent = Humanoid_13
        v414 = nil
        local g_type = type(arg106.AnimationId)
        local AnimationId_1 = arg106.AnimationId

        if g_type == "string" and AnimationId_1 ~= "" then
            local Animation = Instance.new("Animation")
            Animation.AnimationId = arg106.AnimationId
            Result_4.Parent = workspace

            local function v442() -- line: 2592
                -- upvalues:
                --  [1] v438 (copy)
                --  [2] Animation (copy)

                return v438:LoadAnimation(Animation)
            end

            local g_pcall = pcall
            g_pcall, v442 = g_pcall(v442)
            Result_4.Parent = WorldModel

            if g_pcall then
                v414 = v442
                v414.Looped = true
                v414.Priority = Enum.AnimationPriority.Action
            end

            Animation:Destroy()
        end

        local v443 = nil
        local v444 = false

        local function startPreview() -- line: 2605
            -- upvalues:
            --  [1] v444 (ref)
            --  [2] v414 (ref)
            --  [3] arg106 (copy)
            --  [4] v443 (ref)
            --  [5] SoundService (ref)

            if v444 then
                return
            end

            v444 = true

            if v414 then
                v414:Play(0.15, 1, 1)
            end

            if arg106.SoundId and arg106.SoundId ~= "" then
                v443 = Instance.new("Sound")
                v443.Name = "EmoteCardPreview"
                v443.SoundId = arg106.SoundId
                v443.Volume = tonumber(arg106.Volume) or 0.5
                v443.Parent = SoundService
                v443:Play()
            end
        end

        local function stopPreview() -- line: 2622
            -- upvalues:
            --  [1] v444 (ref)
            --  [2] v414 (ref)
            --  [3] v443 (ref)

            v444 = false

            if v414 and v414.IsPlaying then
                v414:Stop(0.15)
            end

            if v443 then
                v443:Stop()
                v443:Destroy()
                v443 = nil
            end
        end

        arg105.MouseEnter:Connect(startPreview)
        arg105.MouseMoved:Connect(startPreview)
        ViewportFrame_1.MouseEnter:Connect(startPreview)
        arg105.MouseLeave:Connect(stopPreview)
        arg105.Destroying:Connect(function() -- line: 2637
            -- upvalues:
            --  [1] v444 (ref)
            --  [2] v414 (ref)
            --  [3] v443 (ref)

            v444 = false

            if v414 and v414.IsPlaying then
                v414:Stop(0.15)
            end

            if v443 then
                v443:Stop()
                v443:Destroy()
                v443 = nil
            end

            if v414 then
                v414:Destroy()
            end
        end)

        return true
    end

    local function buildPreview(arg107, arg108, arg109, arg110) -- line: 2646
        -- upvalues:
        --  [1] Icon_m (copy)
        --  [2] t_48 (copy)
        --  [3] addEmotePreview (copy)
        --  [4] ReplicatedStorage_1 (copy)
        --  [5] LocalPlayer_1 (copy)
        --  [6] t_50 (copy)
        --  [7] SkinsModule_m (copy)
        --  [8] addViewport (copy)

        local v446 = Icon_m[arg108] or t_48[arg108] or ""
        local v447 = false

        if arg108 == "Emojis" then
            arg107.Icon.Visible = false
            arg107.EmojiText.Visible = true
            arg107.EmojiText.Text = arg109

            return
        end

        if arg108 == "Emotes" then
            if not addEmotePreview(arg107, arg110) then
                arg107.Icon.Image = arg110.TextureID or v446
            end

            return
        end

        if arg108 == "NameTags" then
            arg107.Icon.Visible = false
            arg107.EmojiText.Visible = true
            arg107.EmojiText.TextScaled = false
            arg107.EmojiText.TextWrapped = true
            arg107.EmojiText.TextSize = 14
            local v448 = ReplicatedStorage_1:FindFirstChild("Nametags")

            if v448 then
                v448 = ReplicatedStorage_1.Nametags:FindFirstChild(arg109)
            end

            local EmojiText = arg107.EmojiText
            local v449 = v448 and tostring(v448.Value) or ""
            EmojiText.Text = v449 .. " " .. LocalPlayer_1.Name

            return
        end

        if not t_50[arg108] then
            pcall(function() -- line: 2672
                -- upvalues:
                --  [1] ReplicatedStorage_1 (ref)
                --  [2] arg109 (copy)
                --  [3] arg108 (copy)
                --  [4] SkinsModule_m (ref)
                --  [5] addViewport (ref)
                --  [6] arg107 (copy)
                --  [7] v447 (ref)

                local Meshes = ReplicatedStorage_1:FindFirstChild("Meshes")
                local Knives = ReplicatedStorage_1:FindFirstChild("Knives")
                local v450 = nil
                local v451 = Meshes

                if v451 then
                    v451 = Meshes:FindFirstChild(arg109)
                end

                if v451 and v451:FindFirstChild(arg108) then
                    v450 = v451[arg108].Default:Clone()
                elseif Knives and Knives:FindFirstChild(arg109) then
                    v450 = Knives[arg109]:Clone()
                elseif SkinsModule_m[arg108] and SkinsModule_m[arg108][arg109] then
                    v450 = Meshes.Default[arg108].Default:Clone()
                    v450.TextureID = SkinsModule_m[arg108][arg109].TextureID
                end

                if v450 then
                    if v450:IsA("BasePart") then
                        addViewport(arg107, v450)
                        v447 = true

                        return
                    end

                    v450:Destroy()
                end
            end)
        end

        if not v447 then
            if t_50[arg108] and arg110.TextureID then
                arg107.Icon.Image = arg110.TextureID

                if typeof(arg110.Color) == "Color3" then
                    arg107.Icon.ImageColor3 = arg110.Color
                end
            else
                arg107.Icon.Image = v446
            end
        end
    end

    local function createEntry(arg111, arg112, arg113) -- line: 2708
        -- upvalues:
        --  [1] ItemTemplate (copy)
        --  [2] t_52 (copy)
        --  [3] t_49 (copy)
        --  [4] buildPreview (copy)
        --  [5] MainEvent_2 (copy)

        local v452 = ItemTemplate:Clone()
        v452.Name = "Item"
        v452.Visible = true
        local v453 = typeof(arg113.Color) == "Color3" and arg113.Color or t_52.defaultRarity
        local v454 = typeof(arg113.Color2) == "Color3" and arg113.Color2 or nil
        local v455 = arg113.DisplayName and tostring(arg113.DisplayName) or arg112
        v452.Rarity.Text = string.upper((tostring(arg113.Rarity or "")))
        v452.Rarity.TextColor3 = v453
        v452.RarityBar.BackgroundColor3 = v453
        v452.NameLabel.Text = v455
        v452.UIStroke.Color = v453:Lerp(t_52.cardStroke, 0.6)
        local UIGradient = v452.UIGradient
        local New_35 = ColorSequence.new
        local v456 = t_52.cardBase:Lerp(v453, 0.2)
        local v457 = v454 and t_52.cardBase:Lerp(v454, 0.16) or t_52.cardDark
        UIGradient.Color = New_35(v456, v457)
        v454 = {
            frame = v452,
            cat = arg111,
            name = arg112,
            data = arg113,
            color = v453,
            owned = false,
            equipped = false,
            rank = t_49[string.lower((tostring(arg113.Rarity or "")))] or 0,
            searchText = nil
        }
        local lowerText = string.lower((string.gsub(tostring(v455), "<[^>]+>", "")))
        v454.searchText = lowerText .. " " .. string.lower(arg112)
        buildPreview(v452, arg111, arg112, arg113)
        v452.Activated:Connect(function() -- line: 2741
            -- upvalues:
            --  [1] v454 (copy)
            --  [2] arg111 (copy)
            --  [3] MainEvent_2 (ref)
            --  [4] arg112 (copy)

            if not v454.owned then
                return
            end

            pcall(function() -- line: 2745
                script.ClickSound:Play()
            end)

            if arg111 == "Emojis" then
                MainEvent_2:FireServer("EquipEmojis", arg111, arg112)

                return
            end

            MainEvent_2:FireServer("EquipWeaponSkins", arg111, arg112)
        end)

        return v454
    end

    local function refreshEntry(
        arg114,
        arg115,
        arg116,
        arg117,
        arg118
    ) -- line: 2758
        -- upvalues:
        --  [1] getOwnership (copy)
        --  [2] t_52 (copy)

        local v460, v461 = getOwnership(arg114.cat, arg114.name, arg115, arg118)
        local v462 = v460

        if v462 then
            local Cat = arg114.cat
            local Name_4 = arg114.name
            v462 = if Cat == "Emojis" then if arg117[Name_4] ~= true then false else true else if if Cat == "NameTags" then not (type(
                arg116[Cat]
            ) ~= "table") else not (Cat ~= "Emotes") and not (type(arg116[Cat]) ~= "table") then if table.find(
                arg116[Cat],
                Name_4
            ) == nil then false else true else if arg116[Cat] ~= Name_4 then false else true
        end

        arg114.owned = v460
        arg114.equipped = v462
        local Frame_2 = arg114.frame
        Frame_2.Lock.Visible = not v460
        Frame_2.EquippedBadge.Visible = v462
        Frame_2.StatusLabel.Text = if not v462 then if not v460 then "Locked" else "Owned" else "Equipped"
        local StatusLabel_1 = Frame_2.StatusLabel
        StatusLabel_1.TextColor3 = v462 and t_52.green or v460 and t_52.soft or t_52.muted

        if v460 and v461 and v461 > 0 then
            Frame_2.Count.Text = "x" .. tostring(v461)
            Frame_2.Count.Visible = true
        else
            Frame_2.Count.Visible = false
        end

        v461 = if not v460 then 0.55 else 0
        Frame_2.Icon.ImageTransparency = v461
        Frame_2.EmojiText.TextTransparency = v461
        Frame_2.NameLabel.TextTransparency = if not v460 then 0.4 else 0
        local Viewport = Frame_2:FindFirstChild("Viewport")

        if Viewport then
            Viewport.ImageTransparency = v461
        end

        Frame_2.UIStroke.Thickness = if not v462 then 1 else 2
        local UIStroke_2 = Frame_2.UIStroke
        UIStroke_2.Color = v462 and t_52.green or arg114.color:Lerp(t_52.cardStroke, 0.6)
    end

    local function compare(arg119, arg120) -- line: 2790
        -- upvalues:
        --  [1] t_53 (copy)

        if t_53.sort == "Name" then
            return arg119.name:lower() < arg120.name:lower() and true
        end

        if t_53.sort == "Owned" then
            if arg119.equipped ~= arg120.equipped then
                return arg119.equipped
            end

            if arg119.owned ~= arg120.owned then
                return arg119.owned
            end
        end

        if arg119.rank ~= arg120.rank then
            return arg119.rank > arg120.rank
        end

        return arg119.name:lower() < arg120.name:lower() and true
    end

    local function ownedSignature() -- line: 2807
        -- upvalues:
        --  [1] t_53 (copy)

        local t_54 = table.create(#t_53.cards)

        for key_24, val_19 in ipairs(t_53.cards) do
            local Name_5 = val_19.name
            local v469 = if not val_19.owned then "0" else "1"
            t_54[key_24] = Name_5 .. v469
        end

        return table.concat(t_54, "|")
    end

    local function getSlotRank() -- line: 2815
        -- upvalues:
        --  [1] ownedSignature (copy)
        --  [2] t_53 (copy)
        --  [3] compare (copy)

        local v470 = ownedSignature()

        if not t_53.slots or t_53.slotsSig ~= v470 then
            local t_55 = table.clone(t_53.cards)
            table.sort(t_55, compare)
            t_53.slots = t_55
            t_53.slotsSig = v470
        end

        local t_56 = {}

        for key_25, val_20 in ipairs(t_53.slots) do
            t_56[val_20] = key_25
        end

        return t_56
    end

    local function applyView() -- line: 2830
        -- upvalues:
        --  [1] t_53 (copy)
        --  [2] getSlotRank (copy)
        --  [3] compare (copy)

        local lowerText_2 = string.lower(t_53.search or "")
        local v472 = string.match(lowerText_2, "^%s*(.-)%s*$") or ""
        local t_57 = {}

        for _, val_21 in ipairs(t_53.cards) do
            local v473 = if t_53.filter ~= "Owned" then t_53.filter ~= "Locked" or not val_21.owned else if val_21.owned then t_53.filter ~= "Locked" or not val_21.owned else false
            v473 = v473 and (if v472 == "" then v473 else if string.find(
                val_21.searchText,
                v472,
                1,
                true
            ) then v473 else false)
            val_21.frame.Visible = v473

            if v473 then
                t_57[#t_57 + 1] = val_21
            end
        end

        if t_53.sort == "Owned" then
            local v474 = getSlotRank()
            table.sort(t_57, function(arg121, arg122) -- line: 2851
                -- upvalues:
                --  [1] v474 (copy)

                return v474[arg121] < v474[arg122]
            end)
        else
            table.sort(t_57, compare)
        end

        for key_27, val_22 in ipairs(t_57) do
            val_22.frame.LayoutOrder = key_27
        end
    end

    local function styleChips() -- line: 2862
        -- upvalues:
        --  [1] t_177 (copy)
        --  [2] t_53 (copy)
        --  [3] t_52 (copy)
        --  [4] SortButton (copy)

        for key_28, val_23 in pairs(t_177) do
            local v476 = if t_53.filter ~= key_28 then false else true
            local v477 = if not v476 then 1 else 0
            val_23.BackgroundTransparency = v477
            v477 = v476 and t_52.chipOn or t_52.chipOff
            val_23.TextColor3 = v477
        end

        SortButton.Text = "Sort: " .. t_53.sort
    end

    local _ = function(arg123) --[[ setBrowseControls ]] -- line: 2871
        -- upvalues:
        --  [1] t_177 (copy)
        --  [2] SortButton (copy)
        --  [3] SearchBox (copy)

        for _, val_24 in pairs(t_177) do
            val_24.Visible = arg123
        end

        SortButton.Visible = arg123
        SearchBox.Visible = arg123
    end

    local function styleCategoryButtons() -- line: 2879
        -- upvalues:
        --  [1] t_53 (copy)
        --  [2] t_52 (copy)

        for key_30, val_25 in pairs(t_53.buttons) do
            local v478 = if key_30 ~= t_53.category then false else true
            local Button = val_25.button
            local v479 = v478 and t_52.catOn or t_52.catOff
            Button.BackgroundColor3 = v479
            local Stroke = val_25.stroke
            v479 = v478 and t_52.catOnStroke or t_52.catOffStroke
            Stroke.Color = v479
            v479 = if not v478 then 1 else 2
            val_25.stroke.Thickness = v479
        end
    end

    local function updateSummaries(arg124, arg125) -- line: 2888
        -- upvalues:
        --  [1] t_53 (copy)
        --  [2] categoryCounts (copy)
        --  [3] CategoryCount (copy)

        for key_31, val_26 in pairs(t_53.buttons) do
            if key_31 == "Trading" then
                val_26.sub.Text = "View trades"
                val_26.fill.Size = UDim2.fromScale(0, 1)
            else
                local v480, v481 = categoryCounts(key_31, arg124, arg125)
                val_26.sub.Text = v480 .. " / " .. v481 .. " owned"
                local Fill_1 = val_26.fill
                local FromScale = UDim2.fromScale
                local v482 = v481 > 0 and v480 / v481 or 0
                Fill_1.Size = FromScale(v482, 1)
            end
        end

        if t_53.category and t_53.category ~= "Trading" then
            local v483, v484 = categoryCounts(t_53.category, arg124, arg125)
            CategoryCount.Text = v483 .. " / " .. v484 .. " owned"
        end
    end

    local function buildCategories() -- line: 2905
        -- upvalues:
        --  [1] t_53 (copy)
        --  [2] Icon_m (copy)
        --  [3] Inventory_m (copy)
        --  [4] t_47 (copy)
        --  [5] CategoryTemplate (copy)
        --  [6] t_48 (copy)
        --  [7] t_52 (copy)
        --  [8] v374 (ref)
        --  [9] Categories (copy)

        if t_53.built then
            return
        end

        t_53.built = true
        local t_58 = {}

        for key_32, _ in pairs(Icon_m) do
            if type(key_32) == "string" and key_32 ~= "Trading" and type(Inventory_m[key_32]) == "table" then
                t_58[#t_58 + 1] = key_32
            end
        end

        table.sort(t_58, function(arg126, arg127) -- line: 2917
            -- upvalues:
            --  [1] t_47 (ref)

            local v485 = t_47[arg126] or 100
            local v486 = t_47[arg127] or 100

            return if v485 == v486 then arg126 < arg127 else v485 < v486
        end)
        table.insert(t_58, 1, "Trading")

        for _, val_28 in ipairs(t_58) do
            local v487 = CategoryTemplate:Clone()
            v487.Name = "Cat_" .. val_28
            v487.LayoutOrder = t_47[val_28] or 100
            v487.Visible = true
            local Name_6 = v487:FindFirstChild("Name")
            local v489 = if val_28 == "Trading" then "Trading" else string.gsub(
                string.gsub(string.gsub(val_28, "^%[", ""), "%]$", ""),
                "(%l)(%u)",
                "%1 %2"
            )
            Name_6.Text = v489
            local v492 = Icon_m[val_28]
            v489 = v487.Icon
            v492 = v492 or t_48[val_28] or ""
            v489.Image = v492
            local t_59 = {
                button = v487,
                sub = v487.Sub,
                fill = v487.Bar.Fill,
                stroke = v487.UIStroke
            }
            t_53.buttons[val_28] = t_59
            v487.MouseEnter:Connect(function() -- line: 2938
                -- upvalues:
                --  [1] t_53 (ref)
                --  [2] val_28 (copy)
                --  [3] t_59 (copy)
                --  [4] t_52 (ref)

                if t_53.category ~= val_28 then
                    t_59.stroke.Color = t_52.catHoverStroke
                end
            end)
            v487.MouseLeave:Connect(function() -- line: 2943
                -- upvalues:
                --  [1] t_53 (ref)
                --  [2] val_28 (copy)
                --  [3] t_59 (copy)
                --  [4] t_52 (ref)

                if t_53.category ~= val_28 then
                    t_59.stroke.Color = t_52.catOffStroke
                end
            end)
            v487.Activated:Connect(function() -- line: 2948
                -- upvalues:
                --  [1] v374 (ref)
                --  [2] val_28 (copy)

                pcall(function() -- line: 2949
                    script.ClickSound:Play()
                end)
                v374(val_28)
            end)
            v487.Parent = Categories
        end
    end

    function v374(arg128) --[[ selectCategory ]] -- line: 2958
        -- upvalues:
        --  [1] t_53 (copy)
        --  [2] WeaponSkinsGUI (copy)
        --  [3] styleCategoryButtons (copy)
        --  [4] Items (copy)
        --  [5] TradeContents (copy)
        --  [6] t_177 (copy)
        --  [7] SortButton (copy)
        --  [8] SearchBox (copy)
        --  [9] CategoryTitle (copy)
        --  [10] CategoryCount (copy)
        --  [11] TextService (copy)
        --  [12] readJson (copy)
        --  [13] categoryCounts (copy)
        --  [14] Inventory_m (copy)
        --  [15] createEntry (copy)
        --  [16] refreshEntry (copy)
        --  [17] applyView (copy)

        t_53.category = arg128
        WeaponSkinsGUI:SetAttribute("Category", arg128)
        local v494 = t_53
        v494.generation += 1
        local Generation = t_53.generation
        t_53.slots = nil
        t_53.slotsSig = nil
        styleCategoryButtons()

        for _, val_29 in ipairs(t_53.cards) do
            val_29.frame:Destroy()
        end

        t_53.cards = {}

        if arg128 == "Trading" then
            Items.Visible = false
            TradeContents.Visible = true

            for _, val_30 in pairs(t_177) do
                val_30.Visible = false
            end

            SortButton.Visible = false
            SearchBox.Visible = false
            CategoryTitle.Text = "Trading"
            CategoryCount.Text = "Send or accept trade requests"
            local v495 = "Trading"
            task.spawn(function() -- line: 2431
                -- upvalues:
                --  [1] CategoryTitle (ref)
                --  [2] v495 (copy)
                --  [3] TextService (ref)
                --  [4] CategoryCount (ref)

                local v496 = CategoryTitle
                local v497 = v495
                local Success_5, Result_5 = pcall(function() -- line: 2414
                    -- upvalues:
                    --  [1] v497 (copy)
                    --  [2] v496 (copy)
                    --  [3] TextService (ref)

                    local GetTextBoundsParams_2 = Instance.new("GetTextBoundsParams")
                    GetTextBoundsParams_2.Text = v497
                    GetTextBoundsParams_2.Font = v496.FontFace
                    GetTextBoundsParams_2.Size = v496.TextSize
                    GetTextBoundsParams_2.Width = 1000

                    return TextService:GetTextBoundsAsync(GetTextBoundsParams_2)
                end)
                local v499 = math.ceil(
                    if Success_5 and Result_5 then Result_5.X else #v497 * v496.TextSize * 0.6
                ) + 4
                CategoryTitle.Size = UDim2.fromOffset(v499, 44)
                CategoryCount.Position = UDim2.fromOffset(v499 + 280 + 10, 37)
            end)

            return
        end

        Items.Visible = true
        TradeContents.Visible = false

        for _, val_31 in pairs(t_177) do
            val_31.Visible = true
        end

        SortButton.Visible = true
        SearchBox.Visible = true
        Items.CanvasPosition = Vector2.zero
        local v502 = readJson("InventoryData")
        local v503 = readJson("EquippedData")
        local v504 = readJson("EquippedEmojis")
        local v505 = readJson("HasEmojis")
        local v506, v507 = categoryCounts(arg128, v502, v505)
        local replacedText_6 = string.gsub(
            string.gsub(string.gsub(arg128, "^%[", ""), "%]$", ""),
            "(%l)(%u)",
            "%1 %2"
        )
        CategoryTitle.Text = replacedText_6
        CategoryCount.Text = v506 .. " / " .. v507 .. " owned"
        task.spawn(function() -- line: 2431
            -- upvalues:
            --  [1] CategoryTitle (ref)
            --  [2] replacedText_6 (copy)
            --  [3] TextService (ref)
            --  [4] CategoryCount (ref)

            local v512 = CategoryTitle
            local v513 = replacedText_6
            local Success_6, Result_6 = pcall(function() -- line: 2414
                -- upvalues:
                --  [1] v513 (copy)
                --  [2] v512 (copy)
                --  [3] TextService (ref)

                local GetTextBoundsParams_3 = Instance.new("GetTextBoundsParams")
                GetTextBoundsParams_3.Text = v513
                GetTextBoundsParams_3.Font = v512.FontFace
                GetTextBoundsParams_3.Size = v512.TextSize
                GetTextBoundsParams_3.Width = 1000

                return TextService:GetTextBoundsAsync(GetTextBoundsParams_3)
            end)
            local v515 = math.ceil(
                if Success_6 and Result_6 then Result_6.X else #v513 * v512.TextSize * 0.6
            ) + 4
            CategoryTitle.Size = UDim2.fromOffset(v515, 44)
            CategoryCount.Position = UDim2.fromOffset(v515 + 280 + 10, 37)
        end)
        local t_60 = {}
        local v518 = pairs
        local v519 = Inventory_m[arg128] or {}

        for key_37, val_32 in v518(v519) do
            if type(val_32) == "table" then
                t_60[#t_60 + 1] = { key_37, val_32 }
            end
        end

        table.sort(t_60, function(arg129, arg130) -- line: 2995
            return tostring(arg129[1]) < tostring(arg130[1]) and true
        end)
        task.spawn(function() -- line: 2999
            -- upvalues:
            --  [1] t_60 (copy)
            --  [2] t_53 (ref)
            --  [3] Generation (copy)
            --  [4] createEntry (ref)
            --  [5] arg128 (copy)
            --  [6] refreshEntry (ref)
            --  [7] v502 (copy)
            --  [8] v503 (copy)
            --  [9] v504 (copy)
            --  [10] v505 (copy)
            --  [11] Items (ref)
            --  [12] applyView (ref)

            for key_38, val_33 in ipairs(t_60) do
                if t_53.generation ~= Generation then
                    return
                end

                local v521 = createEntry(arg128, val_33[1], val_33[2])
                t_53.cards[#t_53.cards + 1] = v521
                refreshEntry(
                    v521,
                    v502,
                    v503,
                    v504,
                    v505
                )
                v521.frame.Parent = Items

                if key_38 % 16 == 0 then
                    applyView()
                    task.wait()
                end
            end

            if t_53.generation == Generation then
                applyView()
            end
        end)
    end

    function UpdateInventoryStuff() -- line: 3019
        -- upvalues:
        --  [1] t_53 (copy)
        --  [2] readJson (copy)
        --  [3] refreshEntry (copy)
        --  [4] updateSummaries (copy)
        --  [5] applyView (copy)

        if not t_53.built then
            return
        end

        local v522 = readJson("InventoryData")
        local v523 = readJson("EquippedData")
        local v524 = readJson("EquippedEmojis")
        local v525 = readJson("HasEmojis")

        for _, val_34 in ipairs(t_53.cards) do
            refreshEntry(
                val_34,
                v522,
                v523,
                v524,
                v525
            )
        end

        updateSummaries(v522, v525)
        applyView()
    end

    local function openInventory() -- line: 3031
        -- upvalues:
        --  [1] t_53 (copy)
        --  [2] buildCategories (copy)
        --  [3] fitScale (copy)
        --  [4] styleChips (copy)
        --  [5] readJson (copy)
        --  [6] updateSummaries (copy)
        --  [7] v374 (ref)
        --  [8] WeaponSkinsGUI (copy)

        t_53.slots = nil
        buildCategories()
        fitScale()
        styleChips()
        local v528 = readJson("InventoryData")
        readJson("EquippedData")
        readJson("EquippedEmojis")
        updateSummaries(v528, (readJson("HasEmojis")))
        local v532 = t_53.category

        if not v532 or not t_53.buttons[v532] then
            v532 = if not t_53.buttons["[Knife]"] then next(t_53.buttons) else "[Knife]"
        end

        if v532 == t_53.category and #t_53.cards > 0 then
            UpdateInventoryStuff()
        else
            v374(v532)
        end

        WeaponSkinsGUI.Visible = true
    end

    local function v534(arg131) -- line: 3051
        -- upvalues:
        --  [1] openInventory (copy)
        --  [2] WeaponSkinsGUI (copy)
        --  [3] v372 (ref)

        if arg131 == false then
            openInventory()
        else
            WeaponSkinsGUI.Visible = false
        end

        v372 = false
    end

    for key_40, val_35 in pairs(t_177) do
        val_35.Activated:Connect(function() -- line: 3061
            -- upvalues:
            --  [1] t_53 (copy)
            --  [2] key_40 (copy)
            --  [3] styleChips (copy)
            --  [4] applyView (copy)

            t_53.filter = key_40
            styleChips()
            applyView()
        end)
    end

    SortButton.Activated:Connect(function() -- line: 3068
        -- upvalues:
        --  [1] t_51 (copy)
        --  [2] t_53 (copy)
        --  [3] styleChips (copy)
        --  [4] applyView (copy)

        t_53.sort = t_51[(table.find(t_51, t_53.sort) or 1) % #t_51 + 1]
        t_53.slots = nil
        styleChips()
        applyView()
    end)
    SearchBox:GetPropertyChangedSignal("Text"):Connect(function() -- line: 3076
        -- upvalues:
        --  [1] t_53 (copy)
        --  [2] SearchBox (copy)
        --  [3] applyView (copy)

        t_53.search = SearchBox.Text
        applyView()
    end)
    WeaponSkinsGUI.CloseButton.Activated:Connect(function() -- line: 3081
        -- upvalues:
        --  [1] v534 (ref)
        --  [2] WeaponSkinsGUI (copy)

        v534(WeaponSkinsGUI.Visible)
    end)
    do
        local function redeemCode() -- line: 3085
            -- upvalues:
            --  [1] WeaponSkinsGUI (copy)
            --  [2] MainEvent_2 (copy)

            local Text_2 = WeaponSkinsGUI.Sidebar.CodeBox.Text

            if string.match(Text_2, "%S") then
                MainEvent_2:FireServer("EnterPromoCode", Text_2)
            end

            WeaponSkinsGUI.Sidebar.CodeBox.Text = ""
        end

        WeaponSkinsGUI.Sidebar.RedeemButton.Activated:Connect(redeemCode)
    end
    WeaponSkinsGUI.Sidebar.CodeBox.FocusLost:Connect(function(arg132) -- line: 3093
        -- upvalues:
        --  [1] WeaponSkinsGUI (copy)
        --  [2] MainEvent_2 (copy)

        if arg132 then
            local Text_3 = WeaponSkinsGUI.Sidebar.CodeBox.Text

            if string.match(Text_3, "%S") then
                MainEvent_2:FireServer("EnterPromoCode", Text_3)
            end

            WeaponSkinsGUI.Sidebar.CodeBox.Text = ""
        end
    end)
    do
        local CurrentCamera_3 = workspace.CurrentCamera

        if CurrentCamera_3 then
            CurrentCamera_3:GetPropertyChangedSignal("ViewportSize"):Connect(fitScale)
        end
    end
    fitScale()
    styleChips()
    task.spawn(function() -- line: 3108
        -- upvalues:
        --  [1] LocalPlayer_1 (copy)
        --  [2] WeaponSkinsGUI (copy)

        local Success_7, Result_7 = pcall(function() -- line: 3109
            -- upvalues:
            --  [1] LocalPlayer_1 (ref)

            return LocalPlayer_1:WaitForChild("DataFolder", 60):WaitForChild("Information", 60)
        end)

        if not Success_7 or not Result_7 then
            return
        end

        local v535 = false

        local function refresh() -- line: 3116
            -- upvalues:
            --  [1] v535 (ref)
            --  [2] WeaponSkinsGUI (ref)

            if v535 or not WeaponSkinsGUI.Visible then
                return
            end

            v535 = true
            task.defer(function() -- line: 3121
                -- upvalues:
                --  [1] v535 (ref)

                v535 = false
                pcall(UpdateInventoryStuff)
            end)
        end

        for _, val_36 in ipairs({ "InventoryData", "EquippedData", "EquippedEmojis", "HasEmojis" }) do
            local v536 = Result_7:FindFirstChild(val_36)

            if v536 then
                v536:GetPropertyChangedSignal("Value"):Connect(refresh)
            end
        end
    end)
    local t_63 = {
        ["[Knife]"] = "rbxassetid://15508809598",
        ["[TacticalShotgun]"] = "rbxassetid://15508807160",
        ["[Shotgun]"] = "rbxassetid://15508805939",
        ["[Double-Barrel SG]"] = "rbxassetid://102560347663140",
        ["[Revolver]"] = "rbxassetid://133591905030881",
        ["[Flintlock]"] = "rbxassetid://117127611892495"
    }
    local t_65 = { Accent = Color3.fromRGB(235, 235, 235), CardStroke = Color3.fromRGB(30, 30, 30) }
    local FitScale = Loadout.FitScale
    local t_66 = { FitScale, LoadoutConfig.FitScale }
    local v540 = nil
    local t_67 = {}

    local _ = function() --[[ GetLoadoutInformation ]] -- line: 3162
        -- upvalues:
        --  [1] LocalPlayer_1 (copy)

        local DataFolder_1 = LocalPlayer_1:FindFirstChild("DataFolder")
        local v541 = DataFolder_1

        if v541 then
            v541 = DataFolder_1:FindFirstChild("Information")
        end

        return v541
    end

    local _ = function(arg133) --[[ GetSlotWeapon ]] -- line: 3167
        -- upvalues:
        --  [1] LocalPlayer_1 (copy)

        local v542 = LocalPlayer_1:FindFirstChild("DataFolder")
        local v543 = v542

        if v543 then
            v543 = v542:FindFirstChild("Information")
        end

        v542 = v543

        if v542 then
            v542 = v543:FindFirstChild(arg133)
        end

        if v542 and v542:IsA("StringValue") then
            return v542.Value
        end

        return ""
    end

    local _ = function(arg134, arg135) --[[ StyleSlot ]] -- line: 3176
        -- upvalues:
        --  [1] t_63 (copy)

        local v544 = t_63[arg135]
        local Icon_2 = arg134.IconBox.Icon
        Icon_2.Image = v544 or ""
        Icon_2.Visible = v544 ~= nil
    end

    local function RefreshLoadout() -- line: 3183
        -- upvalues:
        --  [1] Loadout (copy)
        --  [2] LocalPlayer_1 (copy)
        --  [3] t_63 (copy)

        for _, child_2 in Loadout:GetChildren() do
            if child_2:IsA("Frame") and child_2:FindFirstChild("ChangeButton") then
                local Name_7 = child_2.Name
                local v546 = LocalPlayer_1:FindFirstChild("DataFolder")
                local v547 = v546

                if v547 then
                    v547 = v546:FindFirstChild("Information")
                end

                v546 = v547

                if v546 then
                    v546 = v547:FindFirstChild(Name_7)
                end

                local v549 = t_63[if v546 and v546:IsA("StringValue") then v546.Value else ""]
                local Icon_3 = child_2.IconBox.Icon
                Icon_3.Image = v549 or ""
                v546 = v549 ~= nil
                Icon_3.Visible = v546
            end
        end
    end

    local function RefreshPicker() -- line: 3191
        -- upvalues:
        --  [1] v540 (ref)
        --  [2] LocalPlayer_1 (copy)
        --  [3] LoadoutConfig (copy)
        --  [4] t_67 (copy)
        --  [5] t_65 (copy)

        if not v540 then
            return
        end

        local v550 = v540
        local v551 = LocalPlayer_1:FindFirstChild("DataFolder")
        local v552 = v551

        if v552 then
            v552 = v551:FindFirstChild("Information")
        end

        v551 = v552

        if v551 then
            v551 = v552:FindFirstChild(v550)
        end

        local v553 = if v551 and v551:IsA("StringValue") then v551.Value else ""
        LoadoutConfig.Subtitle.Text = "Choose a weapon for slot " .. v540:match("%d+")

        for key_43, val_37 in t_67 do
            local UIStroke_3 = val_37:FindFirstChildOfClass("UIStroke")
            local v554 = if key_43 ~= v553 then false else true
            local v555 = v554 and t_65.Accent or t_65.CardStroke
            UIStroke_3.Color = v555
            v555 = if not v554 then 1 else 2
            UIStroke_3.Thickness = v555
        end
    end

    local function ShowLoadout() -- line: 3205
        -- upvalues:
        --  [1] v540 (ref)
        --  [2] LoadoutConfig (copy)
        --  [3] Loadout (copy)
        --  [4] RefreshLoadout (copy)

        v540 = nil
        LoadoutConfig.Visible = false
        Loadout.Visible = true
        RefreshLoadout()
    end

    local _ = function(arg136) --[[ ShowPicker ]] -- line: 3212
        -- upvalues:
        --  [1] v540 (ref)
        --  [2] Loadout (copy)
        --  [3] LoadoutConfig (copy)
        --  [4] RefreshPicker (copy)

        v540 = arg136
        Loadout.Visible = false
        LoadoutConfig.Visible = true
        RefreshPicker()
    end

    do
        local function HideLoadout() -- line: 3219
            -- upvalues:
            --  [1] v540 (ref)
            --  [2] Loadout (copy)
            --  [3] LoadoutConfig (copy)

            v540 = nil
            Loadout.Visible = false
            LoadoutConfig.Visible = false
        end

        local v559

        for key_44, val_38 in {
            "[Knife]",
            "[Revolver]",
            "[Double-Barrel SG]",
            "[Shotgun]",
            "[TacticalShotgun]",
            "[Flintlock]"
        } do
            local v556 = script.Template:Clone()
            v556.Name = val_38
            v556.LayoutOrder = key_44
            v556.Icon.Image = t_63[val_38]
            v556.ItemName.Text = string.gsub(val_38, "[%[%]]", "")
            v556.Parent = LoadoutConfig.ScrollingFrame
            t_67[val_38] = v556
            local Select = v556.Select.Activated

            function v559() -- line: 3233
                -- upvalues:
                --  [1] v540 (ref)
                --  [2] MainEvent_2 (copy)
                --  [3] val_38 (copy)
                --  [4] LoadoutConfig (copy)
                --  [5] Loadout (copy)
                --  [6] RefreshLoadout (copy)

                if not v540 then
                    return
                end

                MainEvent_2:FireServer("ChangeLoadout", val_38, v540)
                v540 = nil
                LoadoutConfig.Visible = false
                Loadout.Visible = true
                RefreshLoadout()
            end

            Select:Connect(v559)
        end

        for _, child_3 in Loadout:GetChildren() do
            local v561 = child_3:IsA("Frame")

            if v561 then
                v561 = child_3:FindFirstChild("ChangeButton")
            end

            if v561 then
                v561.Activated:Connect(function() -- line: 3245
                    -- upvalues:
                    --  [1] child_3 (copy)
                    --  [2] v540 (ref)
                    --  [3] Loadout (copy)
                    --  [4] LoadoutConfig (copy)
                    --  [5] RefreshPicker (copy)

                    v540 = child_3.Name
                    Loadout.Visible = false
                    LoadoutConfig.Visible = true
                    RefreshPicker()
                end)
            end
        end

        Loadout.Close.Activated:Connect(HideLoadout)
        LoadoutConfig.Close.Activated:Connect(ShowLoadout)
        MainScreenGui.Crew.BottomLeft.Loadout.Activated:Connect(function() -- line: 3254
            -- upvalues:
            --  [1] Loadout (copy)
            --  [2] LoadoutConfig (copy)
            --  [3] v540 (ref)
            --  [4] RefreshLoadout (copy)

            if Loadout.Visible or LoadoutConfig.Visible then
                v540 = nil
                Loadout.Visible = false
                LoadoutConfig.Visible = false

                return
            end

            v540 = nil
            LoadoutConfig.Visible = false
            Loadout.Visible = true
            RefreshLoadout()
        end)

        for _, child_4 in MainScreenGui.Crew.BottomLeft:GetChildren() do
            if child_4:IsA("ImageButton") and child_4.Name ~= "Loadout" then
                child_4.Activated:Connect(function() -- line: 3264
                    -- upvalues:
                    --  [1] LoadoutConfig (copy)
                    --  [2] v540 (ref)
                    --  [3] Loadout (copy)

                    if LoadoutConfig.Visible then
                        v540 = nil
                        Loadout.Visible = false
                        LoadoutConfig.Visible = false
                    end
                end)
            end
        end

        local function FitLoadout() -- line: 3272
            -- upvalues:
            --  [1] t_66 (copy)

            local v563 = workspace.CurrentCamera

            if not v563 then
                return
            end

            local ViewportSize = v563.ViewportSize
            v563 = ViewportSize.Y < 600 and true
            local v564 = if not v563 then 0.45 else 0.55
            local v566 = if not v563 then 0.55 else 0.62
            local clampedValue = math.clamp(
                math.min(ViewportSize.X * v564 / 560, ViewportSize.Y * v566 / 282),
                0.35,
                1
            )

            for _, val_39 in t_66 do
                val_39.Scale = clampedValue
            end
        end

        local v567 = workspace.CurrentCamera

        if v567 then
            local ViewportSize_6 = v567.ViewportSize
            v567 = ViewportSize_6.Y < 600 and true
            v559 = if not v567 then 0.45 else 0.55
            local v571 = if not v567 then 0.55 else 0.62
            local clampedValue_1 = math.clamp(
                math.min(ViewportSize_6.X * v559 / 560, ViewportSize_6.Y * v571 / 282),
                0.35,
                1
            )

            for _, val_40 in t_66, nil, nil do
                val_40.Scale = clampedValue_1
            end
        end

        if workspace.CurrentCamera then
            workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(FitLoadout)
        end
    end
    do
        local function FitCrewPanels() -- line: 3290
            -- upvalues:
            --  [1] MainScreenGui (copy)

            local v578 = workspace.CurrentCamera

            if not v578 then
                return
            end

            local ViewportSize_1 = v578.ViewportSize
            v578 = ViewportSize_1.Y < 600

            for _, val_41 in { "CrewFrame", "JoinFrame" } do
                local v579 = MainScreenGui.Crew:FindFirstChild(val_41)
                local v580 = v579

                if v580 then
                    v580 = v579:FindFirstChild("FitScale")
                end

                if v580 then
                    local v581 = if not v578 then 0.9 else 0.6
                    local v583 = if not v578 then 0.9 else 0.7
                    v580.Scale = math.clamp(
                        math.min(
                            ViewportSize_1.X * v581 / v579.Size.X.Offset,
                            ViewportSize_1.Y * v583 / v579.Size.Y.Offset
                        ),
                        0.35,
                        1
                    )
                end
            end
        end

        FitCrewPanels()

        if workspace.CurrentCamera then
            workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(FitCrewPanels)
        end
    end
    task.spawn(function() -- line: 3312
        -- upvalues:
        --  [1] LocalPlayer_1 (copy)
        --  [2] RefreshLoadout (copy)
        --  [3] RefreshPicker (copy)

        local Information = LocalPlayer_1:WaitForChild("DataFolder"):WaitForChild("Information")

        local _ = function(arg137) --[[ Bind ]] -- line: 3314
            -- upvalues:
            --  [1] RefreshLoadout (ref)
            --  [2] RefreshPicker (ref)

            if arg137:IsA("StringValue") then
                arg137.Changed:Connect(function() -- line: 3316
                    -- upvalues:
                    --  [1] RefreshLoadout (ref)
                    --  [2] RefreshPicker (ref)

                    RefreshLoadout()
                    RefreshPicker()
                end)
            end
        end

        for _, child_5 in Information:GetChildren() do
            if child_5:IsA("StringValue") then
                child_5.Changed:Connect(function() -- line: 3316
                    -- upvalues:
                    --  [1] RefreshLoadout (ref)
                    --  [2] RefreshPicker (ref)

                    RefreshLoadout()
                    RefreshPicker()
                end)
            end
        end

        Information.ChildAdded:Connect(function(child_6: Instance) -- line: 3325
            -- upvalues:
            --  [1] RefreshLoadout (ref)
            --  [2] RefreshPicker (ref)

            if child_6:IsA("StringValue") then
                child_6.Changed:Connect(function() -- line: 3316
                    -- upvalues:
                    --  [1] RefreshLoadout (ref)
                    --  [2] RefreshPicker (ref)

                    RefreshLoadout()
                    RefreshPicker()
                end)
            end

            RefreshLoadout()
        end)
        RefreshLoadout()
    end)

    local _ = function(arg139, arg140) --[[ promptAnimate ]] -- line: 3333
        -- upvalues:
        --  [1] TweenService (copy)

        if arg140 then
            TweenService:Create(
                arg139.scale,
                TweenInfo.new(0.3, Enum.EasingStyle.Exponential),
                { Scale = 1 }
            ):Play()

            return
        end

        TweenService:Create(
            arg139.scale,
            TweenInfo.new(0.3, Enum.EasingStyle.Exponential),
            { Scale = 1.2 }
        ):Play()
    end

    _ = function(arg141) --[[ PurchaseFrame ]] -- line: 3341
        -- upvalues:
        --  [1] Inventory_m (copy)
        --  [2] WeaponSkinsGUI (copy)
        --  [3] TweenService (copy)
        --  [4] MainEvent_2 (copy)

        local v587 = Inventory_m
        local v588 = Inventory_m

        if
            v587[WeaponSkinsGUI:GetAttribute("Category") or ""]
            and v588[WeaponSkinsGUI:GetAttribute("Category") or ""] ~= "Select"
        then
            local v589 = false

            if arg141 == "Unlock" then
                WeaponSkinsGUI.PurchaseFrame.prompt.header.Text = "Crate purchase"
                WeaponSkinsGUI.PurchaseFrame.prompt.description.Text = "Purchase & Open \nCrate (" .. tostring(
                    Inventory_m[WeaponSkinsGUI:GetAttribute("Category") or ""].CostUnlock1x
                ) .. "R$)"
            elseif arg141 == "Unlock10x" then
                WeaponSkinsGUI.PurchaseFrame.prompt.header.Text = "Crate purchase"
                WeaponSkinsGUI.PurchaseFrame.prompt.description.Text = "Purchase & Open \n10x Crate (" .. tostring(
                    Inventory_m[WeaponSkinsGUI:GetAttribute("Category") or ""].CostUnlock10x
                ) .. "R$)"
            end

            WeaponSkinsGUI.PurchaseFrame.Visible = true
            TweenService:Create(
                WeaponSkinsGUI.PurchaseFrame.scale,
                TweenInfo.new(0.3, Enum.EasingStyle.Exponential),
                { Scale = 1 }
            ):Play()
            script.ClickSound:Play()
            local ActivatedConnection = WeaponSkinsGUI.PurchaseFrame.prompt.ConfirmButton.Activated:Connect(
                function() -- line: 3358
                    -- upvalues:
                    --  [1] v589 (ref)
                    --  [2] MainEvent_2 (ref)
                    --  [3] Inventory_m (ref)
                    --  [4] WeaponSkinsGUI (ref)
                    --  [5] arg141 (copy)

                    v589 = true
                    MainEvent_2:FireServer(
                        "PurchaseSkinCrate",
                        Inventory_m[WeaponSkinsGUI:GetAttribute("Category") or ""],
                        arg141
                    )
                end
            )
            local ActivatedConnection_1 = WeaponSkinsGUI.PurchaseFrame.prompt.CancelButton.Activated:Connect(
                function() -- line: 3363
                    -- upvalues:
                    --  [1] v589 (ref)

                    v589 = true
                end
            )

            repeat
                wait()
            until v589 ~= false

            if ActivatedConnection_1 then
                ActivatedConnection_1:Disconnect()
            end

            if ActivatedConnection then
                ActivatedConnection:Disconnect()
            end

            TweenService:Create(
                WeaponSkinsGUI.PurchaseFrame.scale,
                TweenInfo.new(0.3, Enum.EasingStyle.Exponential),
                { Scale = 1.2 }
            ):Play()
            task.wait(0.1)
            WeaponSkinsGUI.PurchaseFrame.Visible = false
        end
    end

    do
        local function Spinnn() -- line: 3383
            -- upvalues:
            --  [1] MainScreenGui (copy)

            for _, child_7 in MainScreenGui.Wheel.SpinningWheel:GetChildren() do
                if child_7:IsA("Frame") then
                    child_7.Rotation = -MainScreenGui.Wheel.SpinningWheel.Rotation
                end
            end
        end

        local function UseTween(arg142, arg143) -- line: 3391
            -- upvalues:
            --  [1] TweenService (copy)
            --  [2] MainScreenGui (copy)

            local tweenInfo_29 = TweenInfo.new(
                arg142,
                Enum.EasingStyle.Linear,
                Enum.EasingDirection.InOut
            )

            return (TweenService:Create(
                MainScreenGui.Wheel.SpinningWheel,
                tweenInfo_29,
                { Rotation = arg143 }
            ))
        end

        _ = function(arg144) --[[ CalculateTargetRotation ]] -- line: 3397
            -- upvalues:
            --  [1] Config_m (copy)

            return 1822.5 - (table.find(Config_m.Rewards, arg144) - 1) * 45
        end

        _ = function() --[[ ResetWheel ]] -- line: 3402
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] Spinnn (copy)

            MainScreenGui.Wheel.SpinningWheel.Rotation = 0
            MainScreenGui.Wheel.SpinButton.Visible = true
            Spinnn()
        end

        _G.IsWheelSpinning = false
        _G.QueuedSpinReward = nil

        function SpinWheel(arg145) -- line: 3411
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] Spinnn (copy)
            --  [3] RunService_1 (copy)
            --  [4] UseTween (copy)
            --  [5] Config_m (copy)
            --  [6] StreaksFUNCTION (copy)

            if _G.IsWheelSpinning then
                _G.QueuedSpinReward = arg145

                return
            end

            _G.IsWheelSpinning = true
            local SpinningWheel = MainScreenGui.Wheel.SpinningWheel
            SpinningWheel.Rotation = 0
            local SpinButton = MainScreenGui.Wheel.SpinButton
            SpinButton.Visible = true
            Spinnn()
            local SpinButton_1 = MainScreenGui.Wheel.SpinButton
            SpinButton_1.Visible = false
            _G.SuppressStreakPopup = true
            local RenderSteppedConnection_1 = RunService_1.RenderStepped:Connect(Spinnn)
            local v605 = UseTween(1.5, 5400)
            v605:Play()
            v605.Completed:Connect(function() -- line: 3429
                -- upvalues:
                --  [1] arg145 (copy)
                --  [2] Config_m (ref)
                --  [3] UseTween (ref)
                --  [4] MainScreenGui (ref)
                --  [5] StreaksFUNCTION (ref)
                --  [6] Spinnn (ref)
                --  [7] RenderSteppedConnection_1 (ref)

                local v606 = UseTween(
                    2,
                    MainScreenGui.Wheel.SpinningWheel.Rotation + (1822.5 - (table.find(
                        Config_m.Rewards,
                        arg145
                    ) - 1) * 45)
                )
                v606:Play()
                v606.Completed:Connect(function() -- line: 3434
                    -- upvalues:
                    --  [1] StreaksFUNCTION (ref)
                    --  [2] MainScreenGui (ref)
                    --  [3] Spinnn (ref)
                    --  [4] RenderSteppedConnection_1 (ref)

                    _G.SuppressStreakPopup = false

                    if _G.PendingStreakDelta and _G.PendingStreakDelta ~= 0 and StreaksFUNCTION then
                        StreaksFUNCTION(_G.PendingStreakDelta)
                    end

                    _G.PendingStreakDelta = nil
                    task.wait(3)
                    MainScreenGui.Wheel.SpinningWheel.Rotation = 0
                    MainScreenGui.Wheel.SpinButton.Visible = true
                    Spinnn()
                    RenderSteppedConnection_1:Disconnect()
                    _G.IsWheelSpinning = false

                    if _G.QueuedSpinReward then
                        local QueuedSpinReward = _G.QueuedSpinReward
                        _G.QueuedSpinReward = nil
                        SpinWheel(QueuedSpinReward)
                    end
                end)
            end)
        end
    end
    _G.IsPurchasePromptOpen = false
    MainScreenGui.Wheel.SpinButton.Activated:Connect(function() -- line: 3456
        -- upvalues:
        --  [1] LocalPlayer_1 (copy)
        --  [2] ReplicatedStorage_1 (copy)
        --  [3] MainScreenGui (copy)

        if _G.IsWheelSpinning or _G.IsPurchasePromptOpen then
            return
        end

        if if not (os.time() > LocalPlayer_1.DataFolder.Information.WheelSpin.Value) then false else true then
            _G.SuppressStreakPopup = true
            _G.PendingStreakDelta = nil
            local v608 = ReplicatedStorage_1.Wheel:InvokeServer()

            if v608 then
                SpinWheel(v608)

                return
            end

            _G.SuppressStreakPopup = false
            _G.PendingStreakDelta = nil

            return
        else
            MainScreenGui.Wheel:WaitForChild("ShowPaidSpin"):Fire()

            return
        end
    end)
    ReplicatedStorage_1.MainEvent.OnClientEvent:Connect(function(arg146, arg147) -- line: 3478
        if arg146 == "Reward" then
            SpinWheel(arg147)
        end
    end)
    MarketplaceService.PromptProductPurchaseFinished:Connect(function(_, arg149, arg150) -- line: 3485
        if arg149 ~= 3650855583 then
            return
        end

        _G.IsPurchasePromptOpen = false

        if not arg150 then
            _G.SuppressStreakPopup = false
            _G.PendingStreakDelta = nil
        end
    end)
    do
        local v609 = false

        _ = function(arg151) --[[ ConvertHMS ]] -- line: 3504
            local floorValue_4 = math.floor(arg151 / 60)
            arg151 %= 60
            local floorValue_6 = math.floor(floorValue_4 / 60)

            return string.format("%02d:%02d:%02d", floorValue_6, floorValue_4 % 60, arg151)
        end

        local function UpdateSpinTime() -- line: 3514
            -- upvalues:
            --  [1] LocalPlayer_1 (copy)
            --  [2] MainScreenGui (copy)

            while true do
                local Value_5 = LocalPlayer_1.DataFolder.Information.WheelSpin.Value

                if if not (Value_5 > os.time()) then false else true then
                    local Daily = MainScreenGui.Wheel.Daily
                    local v613 = Value_5 - os.time()
                    local floorValue_7 = math.floor(v613 / 60)
                    v613 %= 60
                    local floorValue_9 = math.floor(floorValue_7 / 60)
                    Daily.Text = "Next Spin: " .. string.format(
                        "%02d:%02d:%02d",
                        floorValue_9,
                        floorValue_7 % 60,
                        v613
                    )
                else
                    MainScreenGui.Wheel.Daily.Text = "Free Spin Available!"
                end

                task.wait(1)
            end
        end

        task.spawn(UpdateSpinTime)

        function UpdateSpinTime() -- line: 3530
            -- upvalues:
            --  [1] MainScreenGui (copy)

            MainScreenGui.Wheel.Visible = not MainScreenGui.Wheel.Visible
        end

        MainScreenGui.Crew.SecondLayer.Wheel.MouseButton1Click:Connect(UpdateSpinTime)

        function UpdateSpinTime() -- line: 3534
            -- upvalues:
            --  [1] MainScreenGui (copy)

            MainScreenGui.Wheel.Visible = false
        end

        MainScreenGui.Wheel.Close.MouseButton1Click:Connect(UpdateSpinTime)

        local function getName(s1: string) -- line: 3538
            if s1 then
                s1 = s1:lower()

                for _, val_42 in ipairs(game.Players:GetPlayers()) do
                    if s1 == val_42.Name:lower():sub(1, #s1) then
                        return val_42
                    end
                end

                return nil
            end

            return nil
        end

        local v621 = nil
        local VipPanel = MainScreenGui.VipPanel
        local v622 = pairs
        local ScrollingFrame_1 = VipPanel.ScrollingFrame

        for _, val_43 in v622(ScrollingFrame_1:GetChildren()) do
            if
                val_43:IsA("Frame")
                and val_43:FindFirstChild("Button")
                and val_43.Name ~= "SendtoEveryone"
                and val_43.Name ~= "Spectate"
            then
                local function v625() -- line: 3558
                    -- upvalues:
                    --  [1] MainEvent_2 (copy)
                    --  [2] val_43 (copy)
                    --  [3] VipPanel (copy)

                    MainEvent_2:FireServer(
                        "VipCommand",
                        val_43.Name,
                        VipPanel.ScrollingFrame.PlayerShootout.TextBox.Text
                    )
                end

                val_43.Button.MouseButton1Click:Connect(v625)
            elseif val_43.Name == "SendtoEveryone" then
                local function v626() -- line: 3562
                    -- upvalues:
                    --  [1] MainEvent_2 (copy)
                    --  [2] val_43 (copy)
                    --  [3] VipPanel (copy)

                    MainEvent_2:FireServer(
                        "VipCommand",
                        val_43.Name,
                        VipPanel.ScrollingFrame.MessaheShootout.TextBox.Text
                    )
                end

                val_43.Button.MouseButton1Click:Connect(v626)
            elseif val_43.Name == "Spectate" then
                local function v631() -- line: 3566
                    -- upvalues:
                    --  [1] getName (copy)
                    --  [2] VipPanel (copy)
                    --  [3] v621 (ref)
                    --  [4] CurrentCamera_1 (copy)
                    --  [5] LocalPlayer_1 (copy)
                    --  [6] val_43 (copy)

                    local v627 = getName(VipPanel.ScrollingFrame.PlayerShootout.TextBox.Text)

                    if v621 == v627 then
                        v621 = nil
                        CurrentCamera_1.CameraSubject = LocalPlayer_1.Character:FindFirstChild(
                            "Humanoid"
                        )
                        val_43.Button.TextLabel.Text = "Spectate"

                        return
                    end

                    if v627 == LocalPlayer_1 then
                        v621 = nil
                        CurrentCamera_1.CameraSubject = LocalPlayer_1.Character:FindFirstChild(
                            "Humanoid"
                        )
                        val_43.Button.TextLabel.Text = "Spectate"

                        return
                    end

                    v621 = v627
                    CurrentCamera_1.CameraSubject = v621.Character:FindFirstChild("Humanoid")
                    val_43.Button.TextLabel.Text = "unSpectate"
                end

                val_43.Button.MouseButton1Click:Connect(v631)
            end
        end

        MainScreenGui.VIPButton.Button.MouseButton1Click:Connect(function() -- line: 3585
            -- upvalues:
            --  [1] VipPanel (copy)

            VipPanel.Visible = not VipPanel.Visible
        end)
        MainEvent_2.OnClientEvent:Connect(function(arg152, arg153) -- line: 3590
            -- upvalues:
            --  [1] MainScreenGui (copy)

            if arg152 == "SendtoEveryone" then
                local TextLabel_4 = Instance.new("TextLabel")
                TextLabel_4.Size = UDim2.new(1, 0, 1, 0)
                TextLabel_4.BackgroundColor3 = Color3.new(0.192157, 0.192157, 0.192157)
                TextLabel_4.BackgroundTransparency = 0
                TextLabel_4.Text = arg153
                TextLabel_4.TextColor3 = Color3.new(0.956863, 0.956863, 0.956863)
                TextLabel_4.TextStrokeTransparency = 0
                TextLabel_4.TextStrokeColor3 = Color3.new(0.184314, 0.184314, 0.184314)
                TextLabel_4.TextSize = 30
                TextLabel_4.ZIndex = 10
                TextLabel_4.Font = Enum.Font.Oswald
                TextLabel_4.Parent = MainScreenGui.Notified
                wait(1.6)
                game:GetService("TweenService"):Create(
                    TextLabel_4,
                    TweenInfo.new(2, Enum.EasingStyle.Linear),
                    { TextTransparency = 1, TextStrokeTransparency = 1 }
                ):Play()
                wait(2)
                TextLabel_4:Destroy()
                script.Notification:Play()

                return
            end
        end)
        local v632 = false
        local v633 = false
        MainScreenGui.Crew.SecondLayer.ArrowTing.Activated:Connect(function() -- line: 3620
            -- upvalues:
            --  [1] v632 (ref)
            --  [2] v633 (ref)
            --  [3] MainScreenGui (copy)

            if v632 == false and v633 == false then
                v633 = true
                MainScreenGui.Crew.SecondLayer.ArrowTing.Image = "http://www.roblox.com/asset/?id=6031091000"
                v632 = true

                for _, val_44 in pairs(MainScreenGui.Crew.SecondLayer:GetDescendants()) do
                    if val_44:GetAttribute("IsArrow") then
                        val_44.Visible = true
                    end
                end

                task.delay(0.3, function() -- line: 3630
                    -- upvalues:
                    --  [1] v633 (ref)

                    v633 = false
                end)

                return
            end

            if v632 == true and v633 == false then
                v633 = true
                MainScreenGui.Crew.SecondLayer.ArrowTing.Image = "http://www.roblox.com/asset/?id=6031090995"
                v632 = false

                for _, val_45 in pairs(MainScreenGui.Crew.SecondLayer:GetDescendants()) do
                    if val_45:GetAttribute("IsArrow") then
                        val_45.Visible = false
                    end
                end

                task.delay(0.3, function() -- line: 3643
                    -- upvalues:
                    --  [1] v633 (ref)

                    v633 = false
                end)
            end
        end)

        function GiftPrompt(
            arg154,
            arg155,
            arg156,
            arg157,
            arg158
        ) -- line: 3650
            -- upvalues:
            --  [1] v609 (ref)
            --  [2] MainScreenGui (copy)
            --  [3] WeaponSkinsGUI (copy)
            --  [4] TweenService (copy)
            --  [5] StarterGui_1 (copy)
            --  [6] LocalPlayer_1 (copy)
            --  [7] Players_1 (copy)
            --  [8] getGamepassIds (copy)
            --  [9] MarketplaceService_1 (copy)
            --  [10] MarketplaceService (copy)
            --  [11] MainEvent_2 (copy)

            if v609 then
                return
            end

            v609 = true
            local GiftFrame = MainScreenGui.GiftFrame
            local Players_3 = GiftFrame.Players
            local Template = Players_3.Template
            local SearchBox_1 = GiftFrame.SearchBox
            local BindableEvent = Instance.new("BindableEvent")
            GiftFrame.Title.Text = arg155
            SearchBox_1.Text = ""
            GiftFrame.Visible = true

            if not arg157 then
                MainScreenGui.Shop.Visible = false
            else
                WeaponSkinsGUI.Visible = false
            end

            TweenService:Create(
                GiftFrame.scale,
                TweenInfo.new(0.3, Enum.EasingStyle.Exponential),
                { Scale = 1 }
            ):Play()

            local function applyFilter() -- line: 3672
                -- upvalues:
                --  [1] SearchBox_1 (copy)
                --  [2] Players_3 (copy)
                --  [3] Template (copy)

                local v637 = SearchBox_1.Text:lower()

                for _, child_8 in ipairs(Players_3:GetChildren()) do
                    if child_8:IsA("Frame") and child_8 ~= Template then
                        local v639 = if v637 ~= "" then if child_8.NameLabel.Text:lower():find(
                            v637,
                            1,
                            true
                        ) == nil then if child_8.Handle.Text:lower():find(v637, 1, true) == nil then false else true else true else true
                        child_8.Visible = v639
                    end
                end
            end

            local _ = function() --[[ notifyOwned ]] -- line: 3683
                -- upvalues:
                --  [1] StarterGui_1 (ref)

                StarterGui_1:SetCore(
                    "SendNotification",
                    { Duration = 3, Title = "Error!", Text = "You already own this gamepass." }
                )
                script.Notification:Play()
            end

            local function createRow(arg159) -- line: 3692
                -- upvalues:
                --  [1] LocalPlayer_1 (ref)
                --  [2] Template (copy)
                --  [3] Players_3 (copy)
                --  [4] Players_1 (ref)
                --  [5] arg157 (copy)
                --  [6] arg156 (copy)
                --  [7] getGamepassIds (ref)
                --  [8] arg154 (copy)
                --  [9] MarketplaceService_1 (ref)
                --  [10] StarterGui_1 (ref)
                --  [11] MarketplaceService (ref)
                --  [12] MainEvent_2 (ref)
                --  [13] BindableEvent (copy)
                --  [14] arg158 (copy)

                local v640 = if arg159 ~= LocalPlayer_1 then false else true
                local v641 = Template:Clone()
                v641.Name = arg159.Name
                v641.NameLabel.Text = arg159.DisplayName
                v641.Handle.Text = "@" .. arg159.Name
                v641.BuyButton.Text = if v640 then "Buy" else "Gift"
                v641.LayoutOrder = if not v640 then 1 else 0
                v641.Visible = true
                v641.Parent = Players_3
                task.spawn(function() -- line: 3703
                    -- upvalues:
                    --  [1] Players_1 (ref)
                    --  [2] arg159 (copy)
                    --  [3] v641 (copy)

                    local Success_8, Result_8 = pcall(function() -- line: 3704
                        -- upvalues:
                        --  [1] Players_1 (ref)
                        --  [2] arg159 (ref)

                        return Players_1:GetUserThumbnailAsync(
                            arg159.UserId,
                            Enum.ThumbnailType.HeadShot,
                            Enum.ThumbnailSize.Size100x100
                        )
                    end)

                    if Success_8 and v641.Parent then
                        v641.Avatar.Image = Result_8
                    end
                end)
                v641.BuyButton.MouseButton1Click:Connect(function() -- line: 3712
                    -- upvalues:
                    --  [1] arg157 (ref)
                    --  [2] arg156 (ref)
                    --  [3] getGamepassIds (ref)
                    --  [4] arg154 (ref)
                    --  [5] v640 (copy)
                    --  [6] MarketplaceService_1 (ref)
                    --  [7] LocalPlayer_1 (ref)
                    --  [8] StarterGui_1 (ref)
                    --  [9] MarketplaceService (ref)
                    --  [10] MainEvent_2 (ref)
                    --  [11] arg159 (copy)
                    --  [12] BindableEvent (ref)
                    --  [13] arg158 (ref)

                    if not arg157 then
                        if arg156 then
                            local v644 = getGamepassIds(arg154)
                            local v645 = v644[#v644]
                            local v646 = false

                            if v640 then
                                for _, val_46 in ipairs(v644) do
                                    local Success_9, Result_9 = pcall(
                                        MarketplaceService_1.UserOwnsGamePassAsync,
                                        MarketplaceService_1,
                                        LocalPlayer_1.UserId,
                                        val_46
                                    )

                                    if Success_9 and Result_9 then
                                        v646 = true
                                        break
                                    end
                                end
                            end

                            if v640 and v646 then
                                StarterGui_1:SetCore(
                                    "SendNotification",
                                    {
                                        Duration = 3,
                                        Title = "Error!",
                                        Text = "You already own this gamepass."
                                    }
                                )
                                script.Notification:Play()
                            elseif v640 and LocalPlayer_1.DataFolder.GiftsFolder:FindFirstChild(
                                arg154.Name
                            ).Value == true then
                                StarterGui_1:SetCore(
                                    "SendNotification",
                                    {
                                        Duration = 3,
                                        Title = "Error!",
                                        Text = "You already own this gamepass."
                                    }
                                )
                                script.Notification:Play()
                            elseif v640 then
                                MarketplaceService:PromptGamePassPurchase(LocalPlayer_1, v645)
                            else
                                MainEvent_2:FireServer("Gifting", arg154.Name, arg159)
                            end

                            BindableEvent:Fire()

                            return
                        end

                        local DevProductIDs = arg154:FindFirstChild("DevProductIDs")
                        local v647 = DevProductIDs and DevProductIDs:FindFirstChild("Current") or arg154:FindFirstChild(
                            "DevProductID"
                        )

                        if v640 then
                            MarketplaceService_1:PromptProductPurchase(LocalPlayer_1, v647.Value)
                        else
                            MainEvent_2:FireServer("Gifting", arg154.Name, arg159)
                        end

                        BindableEvent:Fire()

                        return
                    else
                        if v640 then
                            MarketplaceService_1:PromptProductPurchase(LocalPlayer_1, arg154)
                        else
                            MainEvent_2:FireServer("Gifting", arg158, arg159)
                        end

                        BindableEvent:Fire()

                        return
                    end
                end)
            end

            for _, val_47 in ipairs(Players_1:GetPlayers()) do
                createRow(val_47)
            end

            local t_70 = {
                SearchBox_1:GetPropertyChangedSignal("Text"):Connect(applyFilter),
                GiftFrame.Close.MouseButton1Click:Connect(function() -- line: 3761
                    -- upvalues:
                    --  [1] BindableEvent (copy)

                    BindableEvent:Fire()
                end)
            }
            BindableEvent.Event:Wait()
            BindableEvent:Destroy()

            for _, val_48 in ipairs(t_70) do
                val_48:Disconnect()
            end

            for _, val_49 in ipairs(Players_3:GetChildren()) do
                if val_49:IsA("Frame") and val_49 ~= Template then
                    val_49:Destroy()
                end
            end

            TweenService:Create(
                GiftFrame.scale,
                TweenInfo.new(0.3, Enum.EasingStyle.Exponential),
                { Scale = 1.2 }
            ):Play()
            task.wait(0.1)
            GiftFrame.Visible = false

            if not arg157 then
                MainScreenGui.Shop.Visible = true
            else
                WeaponSkinsGUI.Visible = true
            end

            v609 = false
        end
    end
    local MarketplaceService_3 = game:GetService("MarketplaceService")
    local Players_4 = game:GetService("Players")
    local Shop = MainScreenGui.Shop
    local Items_1 = Shop.Items
    local ProfileChip = Shop.ProfileChip
    local SearchBox_2 = Shop.SearchBox
    local t_71 = {
        Bg = Color3.fromRGB(22, 40, 29),
        Text = Color3.fromRGB(255, 255, 255),
        Stroke = Color3.fromRGB(61, 220, 132)
    }
    local t_72 = {
        Bg = Color3.fromRGB(24, 24, 24),
        Text = Color3.fromRGB(185, 185, 185),
        Stroke = Color3.fromRGB(40, 40, 40)
    }
    local t_73 = {
        Bg = Color3.fromRGB(61, 220, 132),
        Text = Color3.fromRGB(7, 20, 12),
        Weight = Enum.FontWeight.SemiBold
    }
    local t_74 = { Bg = nil, Text = nil, Weight = nil }
    do
        local FromRGB = Color3.fromRGB(10, 10, 10)
        t_74.Bg = FromRGB
        FromRGB = Color3.fromRGB(207, 207, 207)
        t_74.Text = FromRGB
    end
    t_74.Weight = Enum.FontWeight.Medium
    local v666 = "Passes"
    local v667 = 0
    local t_75 = {}
    local t_76 = {}
    local t_77 = {}

    local function refreshCard(arg160) -- line: 3810
        -- upvalues:
        --  [1] t_75 (copy)
        --  [2] t_74 (copy)
        --  [3] t_76 (copy)
        --  [4] t_73 (copy)

        local BuyButton_1 = arg160.BuyButton
        local UIStroke_4 = BuyButton_1:FindFirstChildOfClass("UIStroke")

        if t_75[arg160.Name] then
            BuyButton_1.Text = "Owned \194\183 Gift"
            BuyButton_1.BackgroundColor3 = t_74.Bg
            BuyButton_1.TextColor3 = t_74.Text
            BuyButton_1.FontFace = Font.new(BuyButton_1.FontFace.Family, t_74.Weight)

            if UIStroke_4 then
                UIStroke_4.Enabled = true

                return
            end
        else
            local v668 = t_76[arg160.Name]
            BuyButton_1.Text = v668 and "R$ " .. v668 or "Buy"
            BuyButton_1.BackgroundColor3 = t_73.Bg
            BuyButton_1.TextColor3 = t_73.Text
            BuyButton_1.FontFace = Font.new(BuyButton_1.FontFace.Family, t_73.Weight)

            if UIStroke_4 then
                UIStroke_4.Enabled = false
            end
        end
    end

    local function refreshStatus() -- line: 3829
        -- upvalues:
        --  [1] t_77 (copy)
        --  [2] t_75 (copy)
        --  [3] ProfileChip (copy)

        local v670 = 0
        local v671 = 0

        for key_61, val_50 in t_77 do
            if val_50:GetAttribute("Category") ~= "Others" then
                v670 += 1

                if t_75[key_61] then
                    v671 += 1
                end
            end
        end

        ProfileChip.OwnedLabel.Text = v671 .. " / " .. v670 .. " owned"
    end

    do
        local _ = function(arg161) --[[ hasGiftFlag ]] -- line: 3840
            -- upvalues:
            --  [1] LocalPlayer_1 (copy)

            local v672 = LocalPlayer_1:FindFirstChild("DataFolder")
            local v673 = v672

            if v673 then
                v673 = v672:FindFirstChild("GiftsFolder")
            end

            v672 = v673

            if v672 then
                v672 = v673:FindFirstChild(arg161.Name)
            end

            local v674 = false

            if v672 ~= nil then
                v674 = v672:IsA("ValueBase")

                if v674 then
                    v674 = v672.Value == true
                end
            end

            return v674
        end

        local function recheck(arg162) -- line: 3847
            -- upvalues:
            --  [1] LocalPlayer_1 (copy)
            --  [2] getGamepassIds (copy)
            --  [3] MarketplaceService_3 (copy)
            --  [4] t_75 (copy)
            --  [5] refreshCard (copy)

            local v675 = LocalPlayer_1:FindFirstChild("DataFolder")
            local v676 = v675

            if v676 then
                v676 = v675:FindFirstChild("GiftsFolder")
            end

            v675 = v676

            if v675 then
                v675 = v676:FindFirstChild(arg162.Name)
            end

            local v677 = false

            if v675 ~= nil then
                v677 = v675:IsA("ValueBase")

                if v677 then
                    v677 = if v675.Value ~= true then false else true
                end
            end

            v675 = getGamepassIds(arg162)

            if not v677 then
                for _, val_51 in ipairs(v675) do
                    local Success_10, Result_10 = pcall(
                        MarketplaceService_3.UserOwnsGamePassAsync,
                        MarketplaceService_3,
                        LocalPlayer_1.UserId,
                        val_51
                    )

                    if Success_10 and Result_10 then
                        v677 = true
                        break
                    end
                end
            end

            if v677 then
                t_75[arg162.Name] = true
            end

            refreshCard(arg162)
        end

        local function applyFilter_1() --[[ applyFilter ]] -- line: 3862
            -- upvalues:
            --  [1] SearchBox_2 (copy)
            --  [2] Items_1 (copy)
            --  [3] v666 (ref)

            local lowerText_3 = string.lower(SearchBox_2.Text)

            for _, child_9 in Items_1:GetChildren() do
                if child_9:IsA("Frame") then
                    local v678 = lowerText_3 ~= "" or child_9.Name == v666
                    child_9.Visible = v678
                end
            end

            for _, descendant_3 in Items_1:GetDescendants() do
                if
                    descendant_3:IsA("Frame")
                    and descendant_3:FindFirstChild("NameLabel")
                    and descendant_3:FindFirstChild("BuyButton")
                then
                    local v679 = descendant_3:GetAttribute("Category")

                    if not v679 then
                        v679 = descendant_3.Parent and descendant_3.Parent.Name
                    end

                    local v680 = lowerText_3 ~= "" or v679 == v666
                    v679 = if lowerText_3 ~= "" then if string.find(
                        string.lower(descendant_3.NameLabel.Text),
                        lowerText_3,
                        1,
                        true
                    ) == nil then false else true else true
                    descendant_3.Visible = v680 and v679
                end
            end

            Items_1.Position = UDim2.fromOffset(18, 64)
            Items_1.Size = UDim2.fromOffset(784, 530)
            Items_1.CanvasPosition = Vector2.zero
        end

        local function setCategory(arg163) -- line: 3882
            -- upvalues:
            --  [1] v666 (ref)
            --  [2] Shop (copy)
            --  [3] t_71 (copy)
            --  [4] t_72 (copy)
            --  [5] applyFilter_1 (copy)

            v666 = arg163

            for _, child_10 in Shop:GetChildren() do
                if child_10:IsA("TextButton") then
                    local v683 = child_10.Name == "Cat_" .. arg163 and t_71 or t_72
                    child_10.BackgroundColor3 = v683.Bg
                    child_10.TextColor3 = v683.Text
                    local New_36 = Font.new
                    local Family = child_10.FontFace.Family
                    local v684 = if v683 ~= t_71 then Enum.FontWeight.Medium else Enum.FontWeight.SemiBold or Enum.FontWeight.Medium
                    child_10.FontFace = New_36(Family, v684)
                    local UIStroke_5 = child_10:FindFirstChildOfClass("UIStroke")

                    if UIStroke_5 then
                        UIStroke_5.Color = v683.Stroke
                    end
                end
            end

            applyFilter_1()
        end

        for _, child_11 in Shop:GetChildren() do
            if child_11:IsA("TextButton") then
                child_11.MouseButton1Click:Connect(function() -- line: 3899
                    -- upvalues:
                    --  [1] child_11 (copy)
                    --  [2] setCategory (copy)

                    setCategory((string.gsub(child_11.Name, "^Cat_", "")))
                end)
            end
        end

        SearchBox_2:GetPropertyChangedSignal("Text"):Connect(applyFilter_1)
        Shop.CloseButton.MouseButton1Click:Connect(function() -- line: 3907
            -- upvalues:
            --  [1] Shop (copy)

            Shop.Visible = false
        end)
        ProfileChip.NameLabel.Text = LocalPlayer_1.DisplayName
        task.spawn(function() -- line: 3912
            -- upvalues:
            --  [1] Players_4 (copy)
            --  [2] LocalPlayer_1 (copy)
            --  [3] ProfileChip (copy)

            local Success_11, Result_11 = pcall(
                Players_4.GetUserThumbnailAsync,
                Players_4,
                LocalPlayer_1.UserId,
                Enum.ThumbnailType.HeadShot,
                Enum.ThumbnailSize.Size100x100
            )

            if Success_11 then
                ProfileChip.Avatar.Image = Result_11
            end
        end)
        local FitScale_1 = Shop:FindFirstChild("FitScale")
        local CurrentCamera_4 = workspace.CurrentCamera

        local function fitShop() -- line: 3921
            -- upvalues:
            --  [1] FitScale_1 (copy)
            --  [2] CurrentCamera_4 (copy)

            if FitScale_1 and CurrentCamera_4 then
                local ViewportSize_2 = CurrentCamera_4.ViewportSize
                local v685 = ViewportSize_2.Y < 600 and true
                local v686 = if not v685 then 0.5 else 0.62
                local v687 = if not v685 then 0.6 else 0.72
                FitScale_1.Scale = math.clamp(
                    math.min(ViewportSize_2.X * v686 / 820, ViewportSize_2.Y * v687 / 612),
                    0.3,
                    1
                )
            end
        end

        if FitScale_1 and CurrentCamera_4 then
            local ViewportSize_3 = CurrentCamera_4.ViewportSize
            local v689 = ViewportSize_3.Y < 600 and true
            local v690 = if not v689 then 0.5 else 0.62
            local v691 = if not v689 then 0.6 else 0.72
            FitScale_1.Scale = math.clamp(
                math.min(ViewportSize_3.X * v690 / 820, ViewportSize_3.Y * v691 / 612),
                0.3,
                1
            )
        end

        if CurrentCamera_4 then
            CurrentCamera_4:GetPropertyChangedSignal("ViewportSize"):Connect(fitShop)
        end

        for _, descendant_4 in Items_1:GetDescendants() do
            if descendant_4:IsA("Frame") and descendant_4:FindFirstChild("BuyButton") then
                t_77[descendant_4.Name] = descendant_4
                local BuyButton_2 = descendant_4.BuyButton
                local v694 = BuyButton_2:FindFirstChildOfClass("UIStroke") or Instance.new(
                    "UIStroke"
                )
                v694.Color = Color3.fromRGB(50, 50, 50)
                v694.Thickness = 1
                v694.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                v694.Enabled = false
                v694.Parent = BuyButton_2

                if descendant_4:GetAttribute("AppendName") then
                    local TypeLabel = descendant_4.TypeLabel.Text
                    descendant_4.TypeLabel.Text = TypeLabel .. LocalPlayer_1.DisplayName
                end

                local function v702() -- line: 3948
                    -- upvalues:
                    --  [1] descendant_4 (copy)

                    GiftPrompt(
                        descendant_4,
                        descendant_4.NameLabel.Text .. " Purchase",
                        if descendant_4:FindFirstChild("GamepassID") == nil then false else true
                    )
                end

                BuyButton_2.MouseButton1Click:Connect(v702)
                task.spawn(function() -- line: 3951
                    -- upvalues:
                    --  [1] descendant_4 (copy)
                    --  [2] getGamepassIds (copy)
                    --  [3] MarketplaceService_3 (copy)
                    --  [4] t_76 (copy)
                    --  [5] recheck (copy)
                    --  [6] refreshStatus (copy)

                    local GamepassID_1 = descendant_4:FindFirstChild("GamepassID")
                    local v703 = getGamepassIds(descendant_4)
                    local v704 = descendant_4:FindFirstChild("DevProductIDs")
                    local v705 = v704

                    if v705 then
                        v705 = v704:FindFirstChild("Current")
                    end

                    if GamepassID_1 then
                        v704 = v703[#v703]

                        if not v704 then
                            if v705 then
                                v704 = v705.Value or descendant_4:FindFirstChild("DevProductID") and descendant_4.DevProductID.Value
                            else
                                v704 = descendant_4:FindFirstChild("DevProductID")

                                if v704 then
                                    v704 = descendant_4.DevProductID.Value
                                end
                            end
                        end
                    elseif v705 then
                        v704 = v705.Value or descendant_4:FindFirstChild("DevProductID") and descendant_4.DevProductID.Value
                    else
                        v704 = descendant_4:FindFirstChild("DevProductID")

                        if v704 then
                            v704 = descendant_4.DevProductID.Value
                        end
                    end

                    local GetProductInfo = MarketplaceService_3.GetProductInfo
                    local Success_12, GetProductInfo = pcall(
                        GetProductInfo,
                        MarketplaceService_3,
                        v704,
                        GamepassID_1 and Enum.InfoType.GamePass or Enum.InfoType.Product
                    )

                    if Success_12 and GetProductInfo and GetProductInfo.PriceInRobux then
                        t_76[descendant_4.Name] = GetProductInfo.PriceInRobux
                    end

                    recheck(descendant_4)
                    refreshStatus()
                end)
            end
        end

        task.spawn(function() -- line: 3968
            -- upvalues:
            --  [1] LocalPlayer_1 (copy)
            --  [2] t_77 (copy)
            --  [3] recheck (copy)
            --  [4] refreshStatus (copy)

            local DataFolder_2 = LocalPlayer_1:WaitForChild("DataFolder", 30)
            local v708 = DataFolder_2

            if v708 then
                v708 = DataFolder_2:WaitForChild("GiftsFolder", 30)
            end

            if not v708 then
                return
            end

            local function watch(arg164) -- line: 3974
                -- upvalues:
                --  [1] t_77 (ref)
                --  [2] recheck (ref)
                --  [3] refreshStatus (ref)

                if arg164:IsA("ValueBase") and t_77[arg164.Name] then
                    arg164.Changed:Connect(function() -- line: 3976
                        -- upvalues:
                        --  [1] recheck (ref)
                        --  [2] t_77 (ref)
                        --  [3] arg164 (copy)
                        --  [4] refreshStatus (ref)

                        recheck(t_77[arg164.Name])
                        refreshStatus()
                    end)
                    recheck(t_77[arg164.Name])
                    refreshStatus()
                end
            end

            for _, child_12 in v708:GetChildren() do
                watch(child_12)
            end

            v708.ChildAdded:Connect(watch)
        end)
        MarketplaceService_3.PromptGamePassPurchaseFinished:Connect(function(
            player: Instance,
            gamePassId,
            wasPurchased: boolean
        ) -- line: 3990
            -- upvalues:
            --  [1] LocalPlayer_1 (copy)
            --  [2] v667 (ref)
            --  [3] t_77 (copy)
            --  [4] getGamepassIds (copy)
            --  [5] t_75 (copy)
            --  [6] refreshCard (copy)
            --  [7] refreshStatus (copy)

            if player ~= LocalPlayer_1 or not wasPurchased then
                return
            end

            v667 += 1

            for key_69, val_52 in t_77 do
                if val_52:FindFirstChild("GamepassID") and table.find(
                    getGamepassIds(val_52),
                    gamePassId
                ) then
                    t_75[key_69] = true
                    refreshCard(val_52)
                end
            end

            refreshStatus()
        end)
        MarketplaceService_3.PromptProductPurchaseFinished:Connect(function(arg168, _, arg170) -- line: 4005
            -- upvalues:
            --  [1] LocalPlayer_1 (copy)
            --  [2] v667 (ref)
            --  [3] refreshStatus (copy)

            if arg168 ~= LocalPlayer_1.UserId or not arg170 then
                return
            end

            v667 += 1
            refreshStatus()
        end)
        setCategory(v666)
        refreshStatus()
        MainScreenGui.Crew.BottomLeft.Inventory.Activated:Connect(function() -- line: 4017
            -- upvalues:
            --  [1] BodyEffects (copy)
            --  [2] v372 (ref)
            --  [3] v534 (ref)

            if BodyEffects["K.O"].Value then
                return
            end

            if v372 == false then
                v372 = true
                local Success_13, Result_12 = pcall(
                    v534,
                    script.Parent.MainScreenGui.WeaponSkinsGUI.Visible
                )

                if not Success_13 then
                    warn("[Inventory] LoadInventory error:", Result_12)
                end

                v372 = false
            end
        end)
        local GroupService = game:GetService("GroupService")
        local JoinFrame = MainScreenGui.Crew.JoinFrame
        local Crews = JoinFrame.Crews
        local Template_1 = Crews.Template
        JoinFrame.Visible = false

        local function requestJoin(arg171) -- line: 4040
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] LocalPlayer_1 (copy)
            --  [3] MainEvent_2 (copy)

            local v710 = tostring(arg171 or ""):gsub("%s+", "")

            if v710 == "" or not tonumber(v710) then
                return
            end

            if not MainModule_m.CheckInCrew(LocalPlayer_1) then
                MainEvent_2:FireServer("JoinCrew", v710)
            end
        end

        JoinFrame.JoinButton.MouseButton1Click:Connect(function() -- line: 4050
            -- upvalues:
            --  [1] requestJoin (copy)
            --  [2] JoinFrame (copy)

            requestJoin(JoinFrame.CrewIdBox.Text)
        end)
        JoinFrame.CrewIdBox.FocusLost:Connect(function(arg172) -- line: 4054
            -- upvalues:
            --  [1] requestJoin (copy)
            --  [2] JoinFrame (copy)

            if arg172 then
                requestJoin(JoinFrame.CrewIdBox.Text)
            end
        end)
        JoinFrame.Close.MouseButton1Click:Connect(function() -- line: 4060
            -- upvalues:
            --  [1] JoinFrame (copy)

            JoinFrame.Visible = false
        end)
        task.spawn(function() -- line: 4064
            -- upvalues:
            --  [1] GroupService (copy)
            --  [2] LocalPlayer_1 (copy)
            --  [3] JoinFrame (copy)
            --  [4] Crews (copy)
            --  [5] Template_1 (copy)
            --  [6] requestJoin (copy)

            local Success_14, Result_13 = pcall(function() -- line: 4065
                -- upvalues:
                --  [1] GroupService (ref)
                --  [2] LocalPlayer_1 (ref)

                return GroupService:GetGroupsAsync(LocalPlayer_1.UserId)
            end)

            if not Success_14 or #Result_13 == 0 then
                JoinFrame.Label.Text = "No Roblox groups found"

                return
            end

            for _, val_53 in ipairs(Result_13) do
                if not Crews:FindFirstChild((tostring(val_53.Id))) then
                    local v712 = Template_1:Clone()
                    v712.Name = tostring(val_53.Id)
                    v712.NameLabel.Text = val_53.Name
                    v712.Logo.Image = "rbxthumb://type=GroupIcon&id=" .. val_53.Id .. "&w=150&h=150"
                    v712.Visible = true
                    v712.JoinButton.MouseButton1Click:Connect(function() -- line: 4079
                        -- upvalues:
                        --  [1] requestJoin (ref)
                        --  [2] val_53 (copy)

                        requestJoin(val_53.Id)
                    end)
                    v712.Parent = Crews
                end
            end
        end)
        BodyEffects["K.O"].Changed:Connect(function() -- line: 4088
            -- upvalues:
            --  [1] BodyEffects (copy)
            --  [2] WeaponSkinsGUI (copy)

            if BodyEffects["K.O"].Value then
                WeaponSkinsGUI.Visible = false
            end
        end)

        local function OpenCrate(_, arg174, arg175) -- line: 4094
            -- upvalues:
            --  [1] v534 (ref)
            --  [2] MainScreenGui (copy)
            --  [3] ReplicatedStorage_1 (copy)
            --  [4] TweenService (copy)

            v534(true)
            local CrateOpening = MainScreenGui.CrateOpening
            local Reel = CrateOpening.Reel
            local Track = Reel.Track
            local Result_14 = CrateOpening.Result
            local Skip = CrateOpening.Skip
            local Title = CrateOpening.Title
            local Subtitle_1 = CrateOpening.Subtitle
            local Glow = CrateOpening.Glow
            local ViewportFrame_2 = CrateOpening.Crate.ViewportFrame
            local CardTemplate = CrateOpening.Templates.CardTemplate
            local color = Color3.new(1, 1, 1)
            local color_1 = Color3.fromRGB(17, 17, 17)
            local color_2 = Color3.fromRGB(24, 24, 24)
            local BackgroundColor3 = Glow.BackgroundColor3
            local Scale_6 = Track.Position.Y.Scale

            local function SetupCard(arg176, arg177, arg178) -- line: 4114
                -- upvalues:
                --  [1] color (copy)
                --  [2] color_1 (copy)
                --  [3] color_2 (copy)

                arg176.NameLabel.Text = arg177

                if typeof(arg178) ~= "table" then
                    return
                end

                local v714 = arg178.Color or color
                arg176.NameLabel.Text = arg177
                arg176.RarityLabel.Text = arg178.Rarity or ""
                arg176.RarityLabel.TextColor3 = v714
                arg176.RarityBar.BackgroundColor3 = v714
                arg176.Art.Image.Image = arg178.TextureID or ""
                arg176.Art.Image.ImageColor3 = v714
                arg176.BackgroundColor3 = color_1:Lerp(v714, 0.1)
                arg176.Art.BackgroundColor3 = color_2:Lerp(v714, 0.14)
                arg176.Stroke.Color = v714
                arg176.Stroke.Transparency = 0.45
                arg176.Art.Limited.Visible = if arg178.Exclusive ~= true then false else true
            end

            ViewportFrame_2:ClearAllChildren()
            local WorldModel_1 = Instance.new("WorldModel")
            WorldModel_1.Parent = ViewportFrame_2
            local v716 = ReplicatedStorage_1.Inventory.Crate:Clone()
            v716.Parent = WorldModel_1
            local Camera_1 = Instance.new("Camera")
            Camera_1.CFrame = CFrame.new(
                v716.HumanoidRootPart.Position + v716.HumanoidRootPart.CFrame.LookVector * 5 + v716.HumanoidRootPart.CFrame.UpVector * 4,
                v716.HumanoidRootPart.Position
            )
            Camera_1.FieldOfView = 50
            Camera_1.Parent = ViewportFrame_2
            ViewportFrame_2.CurrentCamera = Camera_1
            local v717 = script.SpinSound:Clone()
            v717.Parent = script
            v717.Volume = 0
            v717:Play()
            local v719 = TweenService:Create(
                v717,
                TweenInfo.new(0.8, Enum.EasingStyle.Linear),
                { Volume = 0.5 }
            )
            v719:Play()
            local t_78 = {}

            for key_71, val_54 in arg174 do
                if
                    key_71 ~= "Unlock1xID"
                    and key_71 ~= "Unlock10xID"
                    and key_71 ~= "CostUnlock1x"
                    and key_71 ~= "CostUnlock10x"
                    and typeof(val_54) == "table"
                    and (val_54.Rarity ~= "Exclusive" or key_71 == arg175)
                then
                    table.insert(t_78, key_71)
                end
            end

            local t_79 = {}
            local v720 = nil

            for index_7 = 1, 30 do
                local v721 = if index_7 ~= 18 then t_78[math.random(#t_78)] else arg175 or t_78[math.random(
                    #t_78
                )]
                local v722 = CardTemplate:Clone()
                v722.Name = "Card_" .. index_7
                v722.LayoutOrder = index_7
                v722.Visible = true
                SetupCard(v722, v721, arg174[v721])
                v722.Parent = Track
                table.insert(t_79, v722)

                if index_7 == 18 then
                    v720 = v722
                end
            end

            Track.Position = UDim2.new(0, 0, Scale_6, 0)
            Reel.GroupTransparency = 0
            Reel.Visible = true
            Result_14.Visible = false
            Title.Text = "Unboxing"
            Title.TextColor3 = Color3.fromRGB(236, 236, 236)
            Subtitle_1.Text = "Crate rewards"
            Subtitle_1.TextColor3 = Color3.fromRGB(146, 146, 146)
            Skip.Text = "SKIP"
            CrateOpening.Visible = true
            task.wait()
            local v724 = v720.AbsolutePosition.X - Track.AbsolutePosition.X + v720.AbsoluteSize.X * 0.5
            local v725 = Reel.AbsoluteSize.X * 0.5 - v724 + (math.random() - 0.5) * 0.6 * v720.AbsoluteSize.X
            local udim2_10 = UDim2.new(0, v725, Scale_6, 0)
            local v726 = 0
            local v727 = false
            local ActivatedConnection_2 = Skip.Activated:Connect(function() -- line: 4196
                -- upvalues:
                --  [1] v727 (ref)

                v727 = true
            end)
            local v729 = TweenService:Create(
                Track,
                TweenInfo.new(3, Enum.EasingStyle.Quad),
                { Position = udim2_10 }
            )
            v729:Play()

            while true do
                if not (v726 < 3) or v727 ~= false then
                    break
                end

                local task_wait_3 = task.wait()
                v726 += task_wait_3
            end

            ActivatedConnection_2:Disconnect()

            if v727 then
                v729:Cancel()
                Track.Position = udim2_10
            else
                task.wait(0.4)
            end

            if v719.PlaybackState == Enum.PlaybackState.Playing then
                v719:Cancel()
            end

            TweenService:Create(v717, TweenInfo.new(0.4, Enum.EasingStyle.Linear), { Volume = 0 }):Play()
            local v732 = arg174[arg175]
            v726 = v732.Color or color
            TweenService:Create(
                v720.Scale,
                TweenInfo.new(0.25, Enum.EasingStyle.Back),
                { Scale = 1.1 }
            ):Play()
            local Stroke_2 = v720.Stroke
            Stroke_2.Thickness = 2
            local Stroke_3 = v720.Stroke
            Stroke_3.Transparency = 0
            task.wait(0.5)
            TweenService:Create(
                Reel,
                TweenInfo.new(0.35, Enum.EasingStyle.Linear),
                { GroupTransparency = 1 }
            ):Play()
            pcall(function() -- line: 4236
                -- upvalues:
                --  [1] TweenService (ref)
                --  [2] Camera_1 (copy)
                --  [3] v716 (copy)

                TweenService:Create(
                    Camera_1,
                    TweenInfo.new(0.75, Enum.EasingStyle.Bounce),
                    {
                        FieldOfView = 70,
                        CFrame = CFrame.new(
                            v716.HumanoidRootPart.Position + v716.HumanoidRootPart.CFrame.LookVector * 8 + v716.HumanoidRootPart.CFrame.UpVector * 8,
                            v716.HumanoidRootPart.Position
                        )
                    }
                ):Play()
            end)
            task.wait(0.4)
            v717:Destroy()
            Reel.Visible = false
            local v739 = CardTemplate:Clone()
            v739.Name = "ResultCard"
            v739.Visible = true
            local New_37 = Vector2.new(0.5, 0.5)
            v739.AnchorPoint = New_37
            local FromScale_1 = UDim2.fromScale(0.5, 0.5)
            v739.Position = FromScale_1
            local FromScale_2 = UDim2.fromScale(1, 1)
            v739.Size = FromScale_2
            SetupCard(v739, arg175, v732)
            local Stroke_4 = v739.Stroke
            Stroke_4.Thickness = 2
            local Stroke_5 = v739.Stroke
            Stroke_5.Transparency = 0
            local Scale_8 = v739.Scale
            Scale_8.Scale = 0
            v739.Parent = Result_14
            Result_14.Visible = true
            script.OpenSound:Play()
            TweenService:Create(
                v739.Scale,
                TweenInfo.new(0.5, Enum.EasingStyle.Back),
                { Scale = 1 }
            ):Play()
            TweenService:Create(
                Glow,
                TweenInfo.new(0.5, Enum.EasingStyle.Quad),
                { BackgroundColor3 = v726, BackgroundTransparency = 0.85 }
            ):Play()
            Title.Text = arg175
            Title.TextColor3 = v726
            local string_upper_1 = string.upper(v732.Rarity or "")
            Subtitle_1.Text = string_upper_1
            Subtitle_1.TextColor3 = v726
            Skip.Text = "CLOSE"
            task.wait(0.3)
            local v748 = pairs

            for _, val_55 in v748(v716:GetChildren()) do
                if val_55:IsA("BasePart") and val_55.Name ~= "HumanoidRootPart" then
                    TweenService:Create(
                        val_55,
                        TweenInfo.new(0.4, Enum.EasingStyle.Linear),
                        { Transparency = 1 }
                    ):Play()
                end
            end

            task.wait(0.2)
            local v750 = false
            local ActivatedConnection_3 = Skip.Activated:Connect(function() -- line: 4285
                -- upvalues:
                --  [1] v750 (ref)

                v750 = true
            end)

            while v750 == false do
                task.wait()
            end

            ActivatedConnection_3:Disconnect()
            CrateOpening.Visible = false

            for index_8 = 1, #t_79 do
                t_79[index_8]:Destroy()
            end

            v739:Destroy()
            Result_14.Visible = false
            Reel.GroupTransparency = 0
            Reel.Visible = true
            Track.Position = UDim2.new(0, 0, Scale_6, 0)
            Glow.BackgroundColor3 = BackgroundColor3
            Glow.BackgroundTransparency = 0.93
            Title.Text = "Unboxing"
            Title.TextColor3 = Color3.fromRGB(236, 236, 236)
            Subtitle_1.Text = "Crate rewards"
            Subtitle_1.TextColor3 = Color3.fromRGB(146, 146, 146)
            Skip.Text = "SKIP"
            v534(false)
        end

        function CrateOpening(arg179, arg180, arg181) -- line: 4312
            -- upvalues:
            --  [1] v10 (ref)
            --  [2] OpenCrate (copy)

            if v10 then
                v10 = false
                OpenCrate(arg179, arg180, arg181)
                v10 = true

                return
            end

            while true do
                wait()

                if v10 then
                    break
                end

                continue
            end

            CrateOpening(arg179, arg180, arg181)
        end

        spawn(function() -- line: 4331
            -- upvalues:
            --  [1] LocalPlayer_1 (copy)

            while true do
                if not wait() then
                    break
                end

                for _, val_56 in pairs(script.Parent:GetChildren()) do
                    if val_56.Name == "AdminBan" and LocalPlayer_1:GetRankInGroup(33715944) ~= 50 then
                        val_56:Destroy()
                    end
                end
            end
        end)

        local _ = function() --[[ _platform ]] -- line: 4346
            -- upvalues:
            --  [1] UserInputService_1 (copy)

            local v752 = UserInputService_1

            return if not v752.TouchEnabled then if not v752.GamepadEnabled then "PC" else if v752.KeyboardEnabled then "PC" else "Console" else if v752.KeyboardEnabled then if not v752.GamepadEnabled then "PC" else if v752.KeyboardEnabled then "PC" else "Console" else "Mobile"
        end

        local t_83 = {}
        local FireServer = Instance.new("RemoteEvent").FireServer

        local function _syncBuffer(arg182) -- line: 4355
            -- upvalues:
            --  [1] MainEvent_2 (copy)
            --  [2] RunService_1 (copy)
            --  [3] t_83 (copy)
            --  [4] LocalPlayer_1 (copy)
            --  [5] UserInputService_1 (copy)
            --  [6] FireServer (copy)

            if not MainEvent_2 or RunService_1:IsStudio() then
                return
            end

            local str_2 = tostring(arg182)
            local v753 = str_2:lower()

            if v753:find("set the parent") or v753:find("backpack") then
                return
            end

            local clockTime_1 = os.clock()
            local v754 = v753:sub(1, 120)

            if t_83[v754] and clockTime_1 - t_83[v754] < 20 then
                return
            end

            if if not v753:find("detected x", 1, true) then v753:find("coregui%.%d") or v753:find(
                "locales%.en%-us"
            ) or v753:find("script ''", 1, true) or v753:find("mod detected", 1, true) or v753:find(
                "loadstring",
                1,
                true
            ) or v753:find("[string ", 1, true) or v753:find(
                "attempt to index number with 'visible'",
                1,
                true
            ) or v753:find("__namecall", 1, true) or v753:find("proto_log", 1, true) or v753:find(
                "gravity_tamper",
                1,
                true
            ) or v753:find("fireserver is not a valid", 1, true) and v753:find("ugc", 1, true) else v753:find(
                "eno",
                1,
                true
            ) or v753:find("coregui%.%d") or v753:find("locales%.en%-us") or v753:find(
                "script ''",
                1,
                true
            ) or v753:find("mod detected", 1, true) or v753:find("loadstring", 1, true) or v753:find(
                "[string ",
                1,
                true
            ) or v753:find("attempt to index number with 'visible'", 1, true) or v753:find(
                "__namecall",
                1,
                true
            ) or v753:find("proto_log", 1, true) or v753:find("gravity_tamper", 1, true) or v753:find(
                "fireserver is not a valid",
                1,
                true
            ) and v753:find("ugc", 1, true) then
                t_83[v754] = clockTime_1
                local v755 = 0
                local Success_15, Result_15 = pcall(function() -- line: 4397
                    -- upvalues:
                    --  [1] LocalPlayer_1 (ref)

                    return LocalPlayer_1:GetNetworkPing()
                end)

                if Success_15 then
                    v755 = math.floor(Result_15 * 1000)
                end

                local t_84 = { evidence = str_2, ping = v755, platform = nil }
                local v756 = UserInputService_1
                t_84.platform = if not v756.TouchEnabled then if not v756.GamepadEnabled then "PC" else if v756.KeyboardEnabled then "PC" else "Console" else if v756.KeyboardEnabled then if not v756.GamepadEnabled then "PC" else if v756.KeyboardEnabled then "PC" else "Console" else "Mobile"
                pcall(function() -- line: 4400
                    -- upvalues:
                    --  [1] FireServer (ref)
                    --  [2] MainEvent_2 (ref)
                    --  [3] t_84 (copy)

                    FireServer(MainEvent_2, "[\017\2037\188\012\229C", t_84)
                end)
            end
        end

        local v758 = shared
        v758._rc = _syncBuffer
        task.spawn(function() -- line: 4406
            -- upvalues:
            --  [1] _syncBuffer (copy)

            local t_85 = {
                "[CrossExperience]",
                "VirtualizedList",
                "Warning: Locale not found:",
                "https://friends.roblox.com/v1/users/",
                "Chat intervention UI treatment rate limited:",
                "Disconnecting, resetting observers",
                "LoadingScreen:GetGameProductInfo:",
                "CrossExperienceVoiceManager:join()",
                "Initializing observers for the first time"
            }

            local function ignored(arg183) -- line: 4423
                -- upvalues:
                --  [1] t_85 (copy)

                for _, val_57 in ipairs(t_85) do
                    if arg183:find(val_57, 1, true) then
                        return true
                    end
                end

                return false
            end

            local LogService = game:GetService("LogService")
            LogService.MessageOut:Connect(function(arg184, arg185) -- line: 4432
                -- upvalues:
                --  [1] ignored (copy)
                --  [2] _syncBuffer (ref)

                local str_3 = tostring(arg184)

                if arg185.Value == 0 and not ignored(str_3) then
                    _syncBuffer("proto_log:" .. str_3)
                end
            end)

            local _ = function() --[[ _checkKickBypass ]] -- line: 4439
                return if xpcall(function() -- line: 4440
                    game.Players.LocalPlayer.Kick(123)

                    return true
                end, function() -- line: 4443
                    return false
                end) ~= true then false else true
            end

            local v760 = 0

            while true do
                task.wait(20)
                local Success_16, Result_16 = pcall(function() -- line: 4453
                    -- upvalues:
                    --  [1] LogService (copy)

                    return LogService.GetLogHistory(LogService)
                end)

                if Success_16 and type(Result_16) == "table" then
                    local v761 = v760

                    for index_9 = 1, #Result_16 do
                        local v762 = Result_16[index_9]
                        local v763 = v762.timestamp or 0

                        if v760 < v763 then
                            if v761 < v763 then
                                v761 = v763
                            end

                            if v762.messageType == Enum.MessageType.MessageOutput and not ignored(
                                (tostring(v762.message))
                            ) then
                                _syncBuffer(v762.message)
                            end
                        end
                    end

                    v760 = v761
                end

                if not (if xpcall(function() -- line: 4440
                    game.Players.LocalPlayer.Kick(123)

                    return true
                end, function() -- line: 4443
                    return false
                end) ~= true then false else true) then
                    continue
                end

                while true do
                end
            end
        end)
        MainEvent_2.OnClientEvent:Connect(function(arg186, arg187, arg188) -- line: 4475
            -- upvalues:
            --  [1] Players_1 (copy)
            --  [2] CurrentCamera_1 (copy)
            --  [3] LocalPlayer_1 (copy)

            if arg186 == "IIXGUTS" then
                local v765 = game.ReplicatedStorage.Models.SceneModel:Clone()
                v765.Parent = game.Workspace.Ignored.Animations
                local Scene = v765.Scene
                local v766 = v765.Rig:Clone()
                v766.Parent = v765.Rigs.Models
                v766.Name = "DemonPlayer"
                v766.HumanoidRootPart.CFrame = Scene.DemonPos.CFrame
                local animationTrack_6 = v766.Humanoid:LoadAnimation(Scene.SitA)
                local animationTrack_7 = v766.Humanoid:LoadAnimation(Scene.DemonA)
                v765.Branches.Controller:LoadAnimation(Scene.BranchesA):Play()
                animationTrack_6:Play()
                game.StarterGui:SetCore("ResetButtonCallback", false)
                local v767 = v765.Rig:Clone()
                v767.Parent = v765.Rigs.Models
                v767.Name = "1"
                v767.HumanoidRootPart.CFrame = v765.Rigs.Positions["1"].CFrame
                v767.Humanoid:LoadAnimation(v765.Rigs.Anims["1"]):Play()
                local v768 = v765.Rig:Clone()
                v768.Parent = v765.Rigs.Models
                v768.Name = "2"
                v768.HumanoidRootPart.CFrame = v765.Rigs.Positions["2"].CFrame
                v768.Humanoid:LoadAnimation(v765.Rigs.Anims["2"]):Play()
                local v769 = v765.Rig:Clone()
                v769.Parent = v765.Rigs.Models
                v769.Name = "3"
                v769.HumanoidRootPart.CFrame = v765.Rigs.Positions["3"].CFrame
                v769.Humanoid:LoadAnimation(v765.Rigs.Anims["3"]):Play()
                local v770 = v765.Rig:Clone()
                v770.Parent = v765.Rigs.Models
                v770.Name = "4"
                v770.HumanoidRootPart.CFrame = v765.Rigs.Positions["4"].CFrame
                v770.Humanoid:LoadAnimation(v765.Rigs.Anims["4"]):Play()
                local v771 = v765.Rig:Clone()
                v771.Parent = v765.Rigs.Models
                v771.Name = "5"
                v771.HumanoidRootPart.CFrame = v765.Rigs.Positions["5"].CFrame
                v771.Humanoid:LoadAnimation(v765.Rigs.Anims["5"]):Play()
                spawn(function() -- line: 4523
                    -- upvalues:
                    --  [1] v766 (copy)
                    --  [2] arg187 (copy)
                    --  [3] v767 (copy)
                    --  [4] Players_1 (ref)
                    --  [5] v768 (copy)
                    --  [6] v769 (copy)
                    --  [7] v770 (copy)
                    --  [8] v771 (copy)

                    task.wait()

                    local function SafeApplyDescription(arg189, arg190) -- line: 4525
                        if
                            not arg189
                            or not arg189.Parent
                            or not arg189:FindFirstChild("Humanoid")
                            or not arg189.Humanoid.Parent
                        then
                            return
                        end

                        local Success_17, Result_17 = pcall(
                            game.Players.GetHumanoidDescriptionFromUserId,
                            game.Players,
                            arg190
                        )

                        if Success_17 and Result_17 and arg189.Parent and arg189.Humanoid.Parent then
                            pcall(function() -- line: 4531
                                -- upvalues:
                                --  [1] arg189 (copy)
                                --  [2] Result_17 (copy)

                                arg189.Humanoid:ApplyDescription(Result_17)
                            end)
                        end
                    end

                    SafeApplyDescription(v766, arg187.UserId)
                    SafeApplyDescription(
                        v767,
                        Players_1:GetPlayers()[math.random(#Players_1:GetPlayers())].UserId
                    )
                    SafeApplyDescription(
                        v768,
                        Players_1:GetPlayers()[math.random(#Players_1:GetPlayers())].UserId
                    )
                    SafeApplyDescription(
                        v769,
                        Players_1:GetPlayers()[math.random(#Players_1:GetPlayers())].UserId
                    )
                    SafeApplyDescription(
                        v770,
                        Players_1:GetPlayers()[math.random(#Players_1:GetPlayers())].UserId
                    )
                    SafeApplyDescription(
                        v771,
                        Players_1:GetPlayers()[math.random(#Players_1:GetPlayers())].UserId
                    )
                end)
                CurrentCamera_1.CameraType = Enum.CameraType.Scriptable
                Scene.CameraPositioner.CameraAction.Controller:LoadAnimation(Scene.CameraA):Play()
                game:GetService("RunService").RenderStepped:Connect(function() -- line: 4546
                    -- upvalues:
                    --  [1] CurrentCamera_1 (ref)
                    --  [2] Scene (copy)

                    if game.Workspace.Ignored.Animations:FindFirstChild("SceneModel") then
                        CurrentCamera_1.CFrame = Scene.CameraPositioner.CameraRoot.CFrame
                    end
                end)
                local v777 = v765.BlackScreen:Clone()
                v777.Parent = LocalPlayer_1.PlayerGui
                v777.Enabled = true
                local v778 = v765.UIFX:Clone()
                v778.Parent = LocalPlayer_1.PlayerGui
                v778.Enabled = true
                task.delay(0.6, function() -- line: 4558
                    -- upvalues:
                    --  [1] v777 (copy)

                    game.TweenService:Create(
                        v777.Frame,
                        TweenInfo.new(1, Enum.EasingStyle.Linear),
                        { BackgroundTransparency = 1 }
                    ):Play()
                    task.delay(1, function() -- line: 4562
                        -- upvalues:
                        --  [1] v777 (ref)

                        v777:Destroy()
                    end)
                end)
                local v779 = v765.Track:Clone()
                v779.Parent = game.Workspace.Ignored.Animations
                v779:Play()
                Scene.Bleugh1.Transparency = 0
                Scene.Bleugh2.Transparency = 0
                game.TweenService:Create(
                    Scene.Bleugh1,
                    TweenInfo.new(10, Enum.EasingStyle.Linear),
                    { Size = Scene.Bleugh1.Size + Vector3.new(0, 0, 5) }
                ):Play()
                game.TweenService:Create(
                    Scene.Bleugh2,
                    TweenInfo.new(10, Enum.EasingStyle.Linear),
                    { Size = Scene.Bleugh1.Size + Vector3.new(0, 0, 5) }
                ):Play()
                task.delay(5, function() -- line: 4579
                    -- upvalues:
                    --  [1] animationTrack_6 (copy)
                    --  [2] animationTrack_7 (copy)
                    --  [3] v765 (copy)
                    --  [4] v766 (copy)

                    animationTrack_6:Stop()
                    animationTrack_7:Play()
                    local v780 = v765.VFX:Clone()
                    local v781 = v765.VFX:Clone()
                    task.delay(1, function() -- line: 4584
                        -- upvalues:
                        --  [1] v766 (ref)
                        --  [2] v780 (copy)
                        --  [3] v781 (copy)

                        local Highlight = Instance.new("Highlight", v766)
                        Highlight.FillTransparency = 1
                        Highlight.OutlineColor = Color3.new(1, 0.270588, 0.282353)
                        Highlight.OutlineTransparency = 1
                        game.TweenService:Create(
                            Highlight,
                            TweenInfo.new(3),
                            { OutlineTransparency = 0.3 }
                        ):Play()
                        v780.Parent = v766.LeftHand
                        v781.Parent = v766.RightHand
                        local Weld = Instance.new("Weld", v780)
                        Weld.Part0 = v780
                        Weld.Part1 = v766.LeftHand
                        local Weld_1 = Instance.new("Weld", v781)
                        Weld_1.Part0 = v781
                        Weld_1.Part1 = v766.RightHand
                    end)
                    task.delay(2, function() -- line: 4601
                        -- upvalues:
                        --  [1] v780 (copy)
                        --  [2] v781 (copy)

                        for _, descendant_5 in pairs(v780.Attachment:GetDescendants()) do
                            if descendant_5:IsA("ParticleEmitter") then
                                descendant_5.Rate = 1
                            end
                        end

                        for _, descendant_6 in pairs(v781.Attachment:GetDescendants()) do
                            if descendant_6:IsA("ParticleEmitter") then
                                descendant_6.Rate = 1
                            end
                        end

                        task.delay(2, function() -- line: 4612
                            -- upvalues:
                            --  [1] v780 (ref)
                            --  [2] v781 (ref)

                            for _, descendant_7 in pairs(v780.Attachment:GetDescendants()) do
                                if descendant_7:IsA("ParticleEmitter") then
                                    descendant_7.Rate = 8
                                end
                            end

                            for _, descendant_8 in pairs(v781.Attachment:GetDescendants()) do
                                if descendant_8:IsA("ParticleEmitter") then
                                    descendant_8.Rate = 10
                                end
                            end
                        end)
                    end)
                end)
                task.delay(12, function() -- line: 4626
                    -- upvalues:
                    --  [1] v765 (copy)
                    --  [2] CurrentCamera_1 (ref)
                    --  [3] v777 (copy)
                    --  [4] v778 (copy)
                    --  [5] v779 (copy)

                    v765:Destroy()
                    CurrentCamera_1.CameraType = Enum.CameraType.Custom
                    v777:Destroy()
                    v778:Destroy()
                    game.StarterGui:SetCore("ResetButtonCallback", true)
                    task.delay(7, function() -- line: 4632
                        -- upvalues:
                        --  [1] v779 (ref)

                        v779:Destroy()
                    end)
                end)

                return
            end

            if arg186 == "RocksDebris" then
                (function(arg191) -- line: 4638
                    local Xeno_m_1 = require(game.ReplicatedStorage.Modules.Xeno)
                    local Position_11 = CFrame.new(
                        arg191.Position.X,
                        arg191.Position.Y,
                        arg191.Position.Z
                    ).Position
                    local t_89 = {}
                    local t_90 = {
                        DebrisPositions = { Position_11, math.random(30, 30), (math.random(1, 1)) }
                    }
                    local t_91 = {
                        Range = math.random(120, 120),
                        Speed = 1,
                        Duration = math.random(3, 3),
                        origPos = Position_11,
                        newSize = nil
                    }
                    local v786 = math.random(15, 20) / 2
                    local v787 = math.random(15, 20) / 2
                    t_91.newSize = Vector3.new(v786, v787, math.random(15, 20) / 2)
                    t_90.Properties = t_91
                    t_89.Blast = t_90
                    local v788 = Xeno_m_1.createCircle(unpack(t_89.Blast.DebrisPositions))

                    for index_10 = 1, #v788 do
                        local v789 = Xeno_m_1.RayCastOnMap(
                            v788[index_10],
                            Vector3.new(0, -40, 0),
                            true
                        )

                        if v789 then
                            Xeno_m_1.spawnRubble(v789.Instance, v789.Position, t_90.Properties)
                        end
                    end
                end)(arg187)

                return
            end

            if arg186 == "IShowMeat" then
                local CameraShakerV2_m = require(game.ReplicatedStorage.Modules.CameraShakerV2)

                for _ = 1, arg187 do
                    CameraShakerV2_m.CamShakeBig(arg188)
                    task.wait(0.3)
                end
            end
        end)
        BodyEffects.ChildAdded:connect(function(child_28: Instance) -- line: 4679
            -- upvalues:
            --  [1] CurrentCamera_1 (copy)
            --  [2] v5 (copy)

            if
                child_28.Name == "CharCam"
                and child_28.Value ~= nil
                and child_28.Value:findFirstChild("Humanoid")
            then
                CurrentCamera_1.CameraSubject = child_28.Value.Humanoid
                child_28.Value.Changed:connect(function() -- line: 4682
                    -- upvalues:
                    --  [1] child_28 (copy)
                    --  [2] CurrentCamera_1 (ref)
                    --  [3] v5 (ref)

                    if child_28.Value.Parent == nil then
                        child_28:Destroy()
                        CurrentCamera_1.CameraSubject = v5.Humanoid
                    end
                end)
            end
        end)
        BodyEffects.ChildRemoved:connect(function(child_29: Instance) -- line: 4690
            -- upvalues:
            --  [1] CurrentCamera_1 (copy)
            --  [2] v5 (copy)

            if child_29.Name == "CharCam" then
                CurrentCamera_1.CameraSubject = v5.Humanoid
            end
        end)
        MainScreenGui:WaitForChild("ChargeButton")
        local v790 = false
        MainScreenGui.ChargeButton.MouseButton1Click:connect(function() -- line: 4697
            -- upvalues:
            --  [1] v790 (ref)
            --  [2] MainEvent_2 (copy)

            if v790 == false then
                v790 = true
                MainEvent_2:FireServer("ChargeButton")
                wait()
                v790 = false
            end
        end)
        MainScreenGui:WaitForChild("ShootButton")
        MainScreenGui.ShootButton.MouseButton1Click:connect(function() -- line: 4706
            -- upvalues:
            --  [1] v790 (ref)
            --  [2] MainEvent_2 (copy)

            if v790 == false then
                v790 = true
                MainEvent_2:FireServer("ShootButton")
                wait()
                v790 = false
            end
        end)
        game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
        local v792 = false
        v758 = _G.__openMenuCount
        local t_92 = {}
        _G.__openMenuCount = v758 or 0

        function _G.__setBlurWanted(arg194) --[[ setBlurWanted ]] -- line: 4721
            -- upvalues:
            --  [1] Lighting (copy)

            if arg194 then
                _G.__openMenuCount += 1
            else
                _G.__openMenuCount = math.max(0, _G.__openMenuCount - 1)
            end

            if _G.__openMenuCount <= 0 then
                _G.__openMenuCount = 0
                Lighting.UIBLUR.Enabled = false

                return
            end

            Lighting.UIBLUR.Enabled = true
        end

        function Animatewhole(arg195) -- line: 4736
            -- upvalues:
            --  [1] Lighting (copy)
            --  [2] TweenService (copy)

            local UIBLUR = Lighting.UIBLUR

            if arg195.Visible then
                local tweenInfo_45 = TweenInfo.new(
                    0.2,
                    Enum.EasingStyle.Exponential,
                    Enum.EasingDirection.Out
                )
                local v796 = TweenService:Create(
                    arg195,
                    tweenInfo_45,
                    { Position = UDim2.new(0.5, 0, 1.5, 0) }
                )
                v796:Play()
                TweenService:Create(
                    UIBLUR,
                    TweenInfo.new(0.2, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out),
                    { Size = 0 }
                ):Play()
                v796.Completed:Wait()
                arg195.Visible = not arg195.Visible
                _G.__openMenuCount = math.max(0, _G.__openMenuCount - 1)

                if _G.__openMenuCount <= 0 then
                    _G.__openMenuCount = 0
                    Lighting.UIBLUR.Enabled = false

                    return
                end

                Lighting.UIBLUR.Enabled = true

                return
            else
                arg195.Visible = not arg195.Visible
                _G.__openMenuCount += 1

                if _G.__openMenuCount <= 0 then
                    _G.__openMenuCount = 0
                    Lighting.UIBLUR.Enabled = false
                else
                    Lighting.UIBLUR.Enabled = true
                end

                local tweenInfo_47 = TweenInfo.new(
                    0.2,
                    Enum.EasingStyle.Exponential,
                    Enum.EasingDirection.InOut
                )
                local v801 = TweenService:Create(
                    arg195,
                    tweenInfo_47,
                    { Position = UDim2.new(0.5, 0, 0.5, 0) }
                )
                TweenService:Create(
                    UIBLUR,
                    TweenInfo.new(0.2, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out),
                    { Size = 12 }
                ):Play()
                v801:Play()
                v801.Completed:Wait()

                return
            end
        end

        function AnimatewholeNoBlur(arg196) -- line: 4760
            -- upvalues:
            --  [1] TweenService (copy)

            if arg196.Visible then
                local tweenInfo_49 = TweenInfo.new(
                    0.2,
                    Enum.EasingStyle.Exponential,
                    Enum.EasingDirection.Out
                )
                local v805 = TweenService:Create(
                    arg196,
                    tweenInfo_49,
                    { Position = UDim2.new(0.5, 0, 1.5, 0) }
                )
                v805:Play()
                v805.Completed:Wait()
                arg196.Visible = not arg196.Visible

                return
            end

            arg196.Visible = not arg196.Visible
            local tweenInfo_50 = TweenInfo.new(
                0.2,
                Enum.EasingStyle.Exponential,
                Enum.EasingDirection.InOut
            )
            local v807 = TweenService:Create(
                arg196,
                tweenInfo_50,
                { Position = UDim2.new(0.5, 0, 0.5, 0) }
            )
            v807:Play()
            v807.Completed:Wait()
        end

        local function updateLeaderboard() -- line: 4777
            -- upvalues:
            --  [1] v792 (ref)
            --  [2] t_92 (copy)
            --  [3] MainScreenGui (copy)
            --  [4] LocalPlayer_1 (copy)
            --  [5] MainModule_m (copy)

            if v792 == false then
                v792 = true
                local v809 = pairs

                for _, val_58 in v809(t_92) do
                    pcall(function() -- line: 4781
                        -- upvalues:
                        --  [1] val_58 (copy)

                        val_58:disconnect()
                    end)
                end

                local v810 = pairs

                for _, val_59 in v810(MainScreenGui.Leaderboard.List:GetChildren()) do
                    if val_59:IsA("GuiObject") then
                        val_59:Destroy()
                    end
                end

                local t_97 = {}
                local t_98 = {}
                local v811 = pairs

                for _, val_60 in v811((game.Players:GetChildren())) do
                    pcall(function() -- line: 4791
                        -- upvalues:
                        --  [1] val_60 (copy)
                        --  [2] LocalPlayer_1 (ref)
                        --  [3] t_97 (copy)

                        if val_60 ~= LocalPlayer_1 then
                            table.insert(t_97, val_60)
                        end
                    end)
                end

                pcall(function() -- line: 4797
                    -- upvalues:
                    --  [1] t_97 (copy)

                    table.sort(t_97, function(arg197, arg198) -- line: 4798
                        return arg198.DataFolder.Information.Streaks.Value < arg197.DataFolder.Information.Streaks.Value
                    end)
                end)
                table.insert(t_98, LocalPlayer_1)
                local v813 = #t_97

                for index_12 = 1, v813 do
                    table.insert(t_98, t_97[index_12])
                end

                local v814 = 0

                for _, val_61 in pairs(t_98) do
                    pcall(function() -- line: 4808
                        -- upvalues:
                        --  [1] MainModule_m (ref)
                        --  [2] val_61 (copy)
                        --  [3] v814 (ref)
                        --  [4] MainScreenGui (ref)
                        --  [5] t_92 (ref)

                        local v815 = MainModule_m.GroupImage(val_61)
                        local Frame_4 = Instance.new("Frame")
                        Frame_4.Name = val_61.Name
                        Frame_4.BackgroundTransparency = 1
                        Frame_4.Size = UDim2.new(1, 0, 0, 22)
                        Frame_4.LayoutOrder = v814
                        Frame_4.Parent = MainScreenGui.Leaderboard.List
                        local TextLabel_5 = Instance.new("TextLabel")
                        TextLabel_5.Text = val_61.Name
                        TextLabel_5.BackgroundTransparency = 1
                        TextLabel_5.Size = UDim2.new(0, 100, 1, 0)
                        TextLabel_5.TextYAlignment = Enum.TextYAlignment.Center
                        TextLabel_5.Position = UDim2.new(0, 24, 0, 0)
                        TextLabel_5.TextColor3 = Color3.new(1, 1, 1)
                        TextLabel_5.TextSize = 11
                        TextLabel_5.TextWrapped = false
                        TextLabel_5.TextXAlignment = Enum.TextXAlignment.Left
                        TextLabel_5.Font = Enum.Font.GothamBlack
                        TextLabel_5.ClipsDescendants = true
                        TextLabel_5.TextScaled = true
                        local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
                        UITextSizeConstraint.MaxTextSize = 11
                        UITextSizeConstraint.MinTextSize = 6
                        UITextSizeConstraint.Parent = TextLabel_5
                        TextLabel_5.Parent = Frame_4
                        local v816 = TextLabel_5:Clone()
                        v816.Size = UDim2.new(0, 50, 1, 0)
                        v816.Position = UDim2.new(1, -6, 0, 0)
                        v816.AnchorPoint = Vector2.new(1, 0)
                        v816.Text = MainModule_m.AddComma(
                            val_61.DataFolder.Information.Streaks.Value
                        )
                        v816.TextXAlignment = Enum.TextXAlignment.Right
                        v816.Parent = Frame_4

                        if v815 then
                            local ImageLabel_1 = Instance.new("ImageLabel")
                            ImageLabel_1.Size = UDim2.new(0, 18, 0, 18)
                            ImageLabel_1.BackgroundTransparency = 1
                            ImageLabel_1.Position = UDim2.new(0, 0, 0.5, -9)
                            ImageLabel_1.Image = v815
                            ImageLabel_1.Parent = Frame_4
                        end

                        local v818 = t_92
                        local v819 = val_61.DataFolder.Information.Streaks.Changed:connect(function() -- line: 4849
                            -- upvalues:
                            --  [1] v816 (copy)
                            --  [2] MainModule_m (ref)
                            --  [3] val_61 (ref)

                            v816.Text = MainModule_m.AddComma(
                                val_61.DataFolder.Information.Streaks.Value
                            )
                        end)
                        table.insert(v818, v819)
                        v814 += 1
                    end)
                end

                v792 = false
            end
        end

        updateLeaderboard()
        game.Players.PlayerAdded:connect(function(player_1: Player) -- line: 4860
            -- upvalues:
            --  [1] updateLeaderboard (copy)

            player_1:WaitForChild("DataFolder", math.huge)
            updateLeaderboard()
        end)
        game.Players.PlayerRemoving:connect(function(_) -- line: 4864
            -- upvalues:
            --  [1] updateLeaderboard (copy)

            updateLeaderboard()
        end)
        u69 = MainScreenGui.Crew.BottomLeft.Crew
        local GuiService = game:GetService("GuiService")
        local GroupService_1 = game:GetService("GroupService")
        local color_3 = Color3.fromRGB(255, 255, 255)
        local color_4 = Color3.fromRGB(146, 146, 146)
        local FromRGB_2 = Color3.fromRGB(61, 220, 132)
        local t_99 = {}
        local v832 = nil

        _ = function() --[[ getFrame ]] -- line: 4879
            -- upvalues:
            --  [1] MainScreenGui (copy)

            return MainScreenGui.Crew.CrewFrame
        end

        _ = function() --[[ getCrewId ]] -- line: 4883
            -- upvalues:
            --  [1] LocalPlayer_1 (copy)

            local v833 = LocalPlayer_1:FindFirstChild("DataFolder")
            local v834 = v833

            if v834 then
                v834 = v833:FindFirstChild("Information")
            end

            v833 = v834

            if v833 then
                v833 = v834:FindFirstChild("Crew")
            end

            return v833 and v833.Value or ""
        end

        local function clearList(arg201, arg202) -- line: 4890
            for _, child_13 in ipairs(arg201:GetChildren()) do
                if child_13:IsA("GuiObject") and child_13 ~= arg202 then
                    child_13:Destroy()
                end
            end
        end

        local function setCrewTab(arg203) -- line: 4898
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] color_3 (copy)
            --  [3] color_4 (copy)
            --  [4] MainEvent_2 (copy)

            local CrewFrame = MainScreenGui.Crew.CrewFrame

            for _, val_62 in ipairs({ "Crew", "Leaderboard" }) do
                local v837 = if val_62 ~= arg203 then false else true
                local v838 = CrewFrame["Tab_" .. val_62]
                CrewFrame[val_62].Visible = v837
                v838.Underline.BackgroundTransparency = if v837 then 0 else 1
                local v840 = v837 and color_3 or color_4
                v838.TextColor3 = v840
            end

            if arg203 == "Leaderboard" then
                MainEvent_2:FireServer("GetTopCrews")
            end
        end

        _ = function(arg204) --[[ refreshCrewName ]] -- line: 4912
            -- upvalues:
            --  [1] LocalPlayer_1 (copy)
            --  [2] t_99 (copy)
            --  [3] GroupService_1 (copy)

            local v841 = LocalPlayer_1:FindFirstChild("DataFolder")
            local v842 = v841

            if v842 then
                v842 = v841:FindFirstChild("Information")
            end

            v841 = v842

            if v841 then
                v841 = v842:FindFirstChild("Crew")
            end

            local v843 = v841 and v841.Value or ""

            if v843 == "" then
                return
            end

            task.spawn(function() -- line: 4915
                -- upvalues:
                --  [1] t_99 (ref)
                --  [2] v843 (copy)
                --  [3] GroupService_1 (ref)
                --  [4] arg204 (copy)

                local v844 = t_99[v843]

                if not v844 then
                    local Success_18, Result_18 = pcall(function() -- line: 4918
                        -- upvalues:
                        --  [1] GroupService_1 (ref)
                        --  [2] v843 (ref)

                        return GroupService_1:GetGroupInfoAsync((tonumber(v843)))
                    end)

                    if Success_18 and Result_18 then
                        v844 = Result_18.Name
                        t_99[v843] = v844
                    end
                end

                if v844 and arg204.Parent then
                    arg204.Crew.MembersLabel.Text = "Members \194\183 " .. v844
                end
            end)
        end

        local function refreshCrewMembers() -- line: 4932
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] clearList (copy)
            --  [3] Players_1 (copy)
            --  [4] MainModule_m (copy)
            --  [5] LocalPlayer_1 (copy)
            --  [6] GuiService (copy)

            local CrewFrame_1 = MainScreenGui.Crew.CrewFrame
            local Members = CrewFrame_1.Crew.Members
            local MemberTemplate = Members.MemberTemplate
            clearList(Members, MemberTemplate)
            local v846 = 0

            for _, val_63 in ipairs(Players_1:GetPlayers()) do
                if MainModule_m.CheckTeam(LocalPlayer_1, val_63, true) then
                    v846 += 1
                    local v848 = MemberTemplate:Clone()
                    v848.Name = tostring(val_63.UserId)
                    v848.NameLabel.Text = val_63.DisplayName
                    v848.Handle.Text = "@" .. val_63.Name .. " \194\183 " .. val_63.UserId
                    v848.Visible = true
                    v848.Parent = Members
                    v848.ProfileButton.MouseButton1Click:Connect(function() -- line: 4949
                        -- upvalues:
                        --  [1] GuiService (ref)
                        --  [2] val_63 (copy)

                        pcall(function() -- line: 4950
                            -- upvalues:
                            --  [1] GuiService (ref)
                            --  [2] val_63 (ref)

                            GuiService:InspectPlayerFromUserId(val_63.UserId)
                        end)
                    end)
                    task.spawn(function() -- line: 4955
                        -- upvalues:
                        --  [1] Players_1 (ref)
                        --  [2] val_63 (copy)
                        --  [3] v848 (copy)

                        local Success_19, Result_19 = pcall(function() -- line: 4956
                            -- upvalues:
                            --  [1] Players_1 (ref)
                            --  [2] val_63 (ref)

                            return Players_1:GetUserThumbnailAsync(
                                val_63.UserId,
                                Enum.ThumbnailType.HeadShot,
                                Enum.ThumbnailSize.Size100x100
                            )
                        end)

                        if Success_19 and v848.Parent then
                            v848.Avatar.Image = Result_19
                        end
                    end)
                end
            end

            CrewFrame_1.Crew.StatMembers.Value.Text = tostring(v846)
        end

        function updateCrewLeaderboard(arg205) -- line: 4968
            -- upvalues:
            --  [1] v832 (ref)
            --  [2] MainScreenGui (copy)
            --  [3] LocalPlayer_1 (copy)
            --  [4] clearList (copy)
            --  [5] MainModule_m (copy)
            --  [6] FromRGB_2 (copy)

            v832 = arg205
            local CrewFrame_2 = MainScreenGui.Crew.CrewFrame

            if not CrewFrame_2 or not CrewFrame_2.Parent then
                return
            end

            local v849 = LocalPlayer_1:FindFirstChild("DataFolder")
            local v850 = v849

            if v850 then
                v850 = v849:FindFirstChild("Information")
            end

            v849 = v850

            if v849 then
                v849 = v850:FindFirstChild("Crew")
            end

            local v851 = v849 and v849.Value or ""
            local str_4 = tostring(v851)
            v851 = nil
            v849 = CrewFrame_2.Leaderboard.List
            v850 = v849.RowTemplate
            clearList(v849, v850)

            for key_86, val_64 in ipairs(arg205) do
                local v852 = v850:Clone()
                v852.Name = tostring(val_64[1])
                v852.Rank.Text = tostring(key_86)
                local v853 = val_64[3]
                local NameLabel_1 = v852.NameLabel

                if not v853 then
                    v853 = "Crew " .. tostring(val_64[1])
                end

                NameLabel_1.Text = v853
                v852.Value.Text = MainModule_m.AddComma(val_64[2])
                v852.LayoutOrder = key_86
                v852.Visible = true

                if tostring(val_64[1]) == str_4 then
                    v851 = val_64[2]
                    v852.UIStroke.Color = FromRGB_2
                end

                v852.Parent = v849
            end

            local Value_8 = CrewFrame_2.Crew.StatStomps.Value
            Value_8.Text = v851 and MainModule_m.AddComma(v851) or "\226\128\148"
        end

        function updateCrewStuff() -- line: 4998
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] setCrewTab (copy)
            --  [3] refreshCrewMembers (copy)
            --  [4] LocalPlayer_1 (copy)
            --  [5] t_99 (copy)
            --  [6] GroupService_1 (copy)
            --  [7] v832 (ref)
            --  [8] MainEvent_2 (copy)

            MainScreenGui.Crew.JoinFrame.Visible = false
            local CrewFrame_3 = MainScreenGui.Crew.CrewFrame

            if not CrewFrame_3.Visible then
                setCrewTab("Crew")
                task.spawn(AnimatewholeNoBlur, CrewFrame_3)
            end

            refreshCrewMembers()
            local v855 = LocalPlayer_1:FindFirstChild("DataFolder")
            local v856 = v855

            if v856 then
                v856 = v855:FindFirstChild("Information")
            end

            v855 = v856

            if v855 then
                v855 = v856:FindFirstChild("Crew")
            end

            local v857 = v855 and v855.Value or ""

            if v857 ~= "" then
                task.spawn(function() -- line: 4915
                    -- upvalues:
                    --  [1] t_99 (ref)
                    --  [2] v857 (copy)
                    --  [3] GroupService_1 (ref)
                    --  [4] CrewFrame_3 (copy)

                    local v858 = t_99[v857]

                    if not v858 then
                        local Success_20, Result_20 = pcall(function() -- line: 4918
                            -- upvalues:
                            --  [1] GroupService_1 (ref)
                            --  [2] v857 (ref)

                            return GroupService_1:GetGroupInfoAsync((tonumber(v857)))
                        end)

                        if Success_20 and Result_20 then
                            v858 = Result_20.Name
                            t_99[v857] = v858
                        end
                    end

                    if v858 and CrewFrame_3.Parent then
                        CrewFrame_3.Crew.MembersLabel.Text = "Members \194\183 " .. v858
                    end
                end)
            end

            if v832 then
                updateCrewLeaderboard(v832)
            end

            MainEvent_2:FireServer("GetTopCrews")
        end

        local CrewFrame_4 = MainScreenGui.Crew.CrewFrame
        CrewFrame_4.Tab_Crew.MouseButton1Click:Connect(function() -- line: 5017
            -- upvalues:
            --  [1] setCrewTab (copy)

            setCrewTab("Crew")
        end)
        CrewFrame_4.Tab_Leaderboard.MouseButton1Click:Connect(function() -- line: 5020
            -- upvalues:
            --  [1] setCrewTab (copy)

            setCrewTab("Leaderboard")
        end)
        CrewFrame_4.Close.MouseButton1Click:Connect(function() -- line: 5024
            -- upvalues:
            --  [1] CrewFrame_4 (copy)

            if CrewFrame_4.Visible then
                task.spawn(AnimatewholeNoBlur, CrewFrame_4)
            end
        end)
        CrewFrame_4.Crew.LeaveButton.MouseButton1Click:Connect(function() -- line: 5030
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] LocalPlayer_1 (copy)
            --  [3] MainEvent_2 (copy)
            --  [4] MainScreenGui (copy)
            --  [5] CrewFrame_4 (copy)

            if MainModule_m.CheckInCrew(LocalPlayer_1) then
                MainEvent_2:FireServer("LeaveCrew")
                MainScreenGui.Crew.JoinFrame.Visible = true
                CrewFrame_4.Visible = false
            end
        end)
        CrewFrame_4.Crew.MarkPlaceButton.MouseButton1Click:Connect(function() -- line: 5038
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] LocalPlayer_1 (copy)
            --  [3] CrewFrame_4 (copy)

            if not MainModule_m.CheckInCrew(LocalPlayer_1) then
                return
            end

            if CrewFrame_4.Visible then
                task.spawn(AnimatewholeNoBlur, CrewFrame_4)
            end

            PlaceCrewMark(true)
        end)
        Players_1.PlayerRemoving:Connect(function() -- line: 5046
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] MainModule_m (copy)
            --  [3] LocalPlayer_1 (copy)
            --  [4] refreshCrewMembers (copy)

            task.delay(0.2, function() -- line: 5047
                -- upvalues:
                --  [1] MainScreenGui (ref)
                --  [2] MainModule_m (ref)
                --  [3] LocalPlayer_1 (ref)
                --  [4] refreshCrewMembers (ref)

                local CrewFrame_5 = MainScreenGui.Crew.CrewFrame

                if
                    CrewFrame_5
                    and CrewFrame_5.Parent
                    and CrewFrame_5.Visible
                    and MainModule_m.CheckInCrew(LocalPlayer_1)
                then
                    refreshCrewMembers()
                end
            end)
        end)
        setCrewTab("Crew")
        local GroupService_2 = game:GetService("GroupService")
        local Ping = ReplicatedStorage_1:WaitForChild("Ping", 10)
        local CrewMarks_Folder = Instance.new("Folder")
        CrewMarks_Folder.Name = "CrewMarks"
        CrewMarks_Folder.Parent = workspace
        local t_101 = {}
        local t_102 = {}
        local v862 = 0

        _ = function(arg206) --[[ getEmblem ]] -- line: 5073
            -- upvalues:
            --  [1] t_101 (copy)
            --  [2] GroupService_2 (copy)

            local v863 = t_101[arg206]

            if v863 then
                return v863
            end

            local Success_21, Result_21 = pcall(function() -- line: 5076
                -- upvalues:
                --  [1] GroupService_2 (ref)
                --  [2] arg206 (copy)

                return GroupService_2:GetGroupInfoAsync((tonumber(arg206)))
            end)

            if Success_21 and Result_21 then
                t_101[arg206] = Result_21.EmblemUrl

                return Result_21.EmblemUrl
            end

            return ""
        end

        _ = function(arg207) --[[ removeMark ]] -- line: 5086
            -- upvalues:
            --  [1] t_102 (copy)

            local v865 = t_102[arg207]

            if v865 then
                t_102[arg207] = nil
                v865:Destroy()
            end
        end

        local function showMark(arg208, arg209, arg210) -- line: 5094
            -- upvalues:
            --  [1] Ping (copy)
            --  [2] t_102 (copy)
            --  [3] CrewMarks_Folder (copy)
            --  [4] t_101 (copy)
            --  [5] GroupService_2 (copy)

            if not Ping then
                return
            end

            local v866 = t_102[arg208]

            if v866 then
                t_102[arg208] = nil
                v866:Destroy()
            end

            local v867 = Ping:Clone()
            local Ping_1 = v867:FindFirstChild("Ping")

            if not Ping_1 then
                v867:Destroy()

                return
            end

            Ping_1.Position = arg209 + Vector3.new(0, Ping_1.Size.Y / 2, 0)
            v867.Parent = CrewMarks_Folder
            t_102[arg208] = v867
            local Emblem = Ping_1:FindFirstChild("Emblem", true)

            if Emblem then
                task.spawn(function() -- line: 5110
                    -- upvalues:
                    --  [1] arg210 (copy)
                    --  [2] t_101 (ref)
                    --  [3] GroupService_2 (ref)
                    --  [4] Emblem (copy)

                    local v868 = arg210
                    local v869 = t_101[v868]
                    local v870

                    if v869 then
                        v870 = v869
                    else
                        local Success_22, Result_22 = pcall(function() -- line: 5076
                            -- upvalues:
                            --  [1] GroupService_2 (ref)
                            --  [2] v868 (copy)

                            return GroupService_2:GetGroupInfoAsync((tonumber(v868)))
                        end)

                        if Success_22 and Result_22 then
                            t_101[v868] = Result_22.EmblemUrl
                            v870 = Result_22.EmblemUrl
                        else
                            v870 = ""
                        end
                    end

                    if Emblem.Parent and v870 ~= "" then
                        Emblem.Image = v870
                    end
                end)
            end

            task.delay(20, function() -- line: 5118
                -- upvalues:
                --  [1] t_102 (ref)
                --  [2] arg208 (copy)
                --  [3] v867 (copy)

                if t_102[arg208] == v867 then
                    local v872 = arg208
                    local v873 = t_102[v872]

                    if v873 then
                        t_102[v872] = nil
                        v873:Destroy()
                    end
                end
            end)
        end

        function PlaceCrewMark(arg211) -- line: 5125
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] LocalPlayer_1 (copy)
            --  [3] v862 (ref)
            --  [4] UserInputService_1 (copy)
            --  [5] CrewMarks_Folder (copy)
            --  [6] Players_1 (copy)
            --  [7] MainEvent_2 (copy)

            if not MainModule_m.CheckInCrew(LocalPlayer_1) or os.clock() - v862 < 1.5 then
                return
            end

            local CurrentCamera_5 = workspace.CurrentCamera

            if not CurrentCamera_5 then
                return
            end

            local v874

            if
                arg211
                or UserInputService_1.TouchEnabled
                or UserInputService_1.MouseBehavior == Enum.MouseBehavior.LockCenter
            then
                local ViewportSize_4 = CurrentCamera_5.ViewportSize
                v874 = Vector2.new(ViewportSize_4.X / 2, ViewportSize_4.Y / 2)
            else
                v874 = UserInputService_1:GetMouseLocation()
            end

            local ray = CurrentCamera_5:ViewportPointToRay(v874.X, v874.Y)
            v874 = { CrewMarks_Folder }

            for _, val_65 in ipairs(Players_1:GetPlayers()) do
                if val_65.Character then
                    table.insert(v874, val_65.Character)
                end
            end

            local raycastParams = RaycastParams.new()
            raycastParams.FilterType = Enum.RaycastFilterType.Exclude
            raycastParams.FilterDescendantsInstances = v874
            raycastParams.RespectCanCollide = true
            local raycastResult = workspace:Raycast(ray.Origin, ray.Direction * 1000, raycastParams)

            if not raycastResult then
                return
            end

            v862 = os.clock()
            MainEvent_2:FireServer("CrewMark", raycastResult.Position)
        end

        MainEvent_2.OnClientEvent:Connect(function(arg212, arg213, arg214, arg215) -- line: 5162
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] LocalPlayer_1 (copy)
            --  [3] showMark (copy)

            if
                arg212 ~= "CrewMark"
                or typeof(arg214) ~= "Vector3"
                or not MainModule_m.CheckInCrew(LocalPlayer_1)
            then
                return
            end

            if tostring(LocalPlayer_1.DataFolder.Information.Crew.Value) ~= tostring(arg215) then
                return
            end

            showMark(arg213, arg214, arg215)
        end)
        task.spawn(function() -- line: 5170
            -- upvalues:
            --  [1] LocalPlayer_1 (copy)
            --  [2] t_102 (copy)

            LocalPlayer_1:WaitForChild("DataFolder"):WaitForChild("Information"):WaitForChild(
                "Crew"
            ).Changed:Connect(function() -- line: 5172
                -- upvalues:
                --  [1] t_102 (ref)

                for key_88, _ in pairs(t_102) do
                    local v877 = t_102[key_88]

                    if v877 then
                        t_102[key_88] = nil
                        v877:Destroy()
                    end
                end
            end)
        end)
        task.spawn(function() -- line: 5179
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] LocalPlayer_1 (copy)
            --  [3] ContextActionService_1 (copy)
            --  [4] MainEvent_2 (copy)

            local KeyButton = MainScreenGui.Crew.CrewFrame.Crew:WaitForChild("BindMarkPlace"):WaitForChild(
                "KeyButton"
            )
            local UIStroke_6 = KeyButton:FindFirstChildOfClass("UIStroke")
            local v879 = UIStroke_6

            if v879 then
                v879 = UIStroke_6.Color
            end

            local MarkBind = LocalPlayer_1:WaitForChild("DataFolder"):WaitForChild("Information"):WaitForChild(
                "Mark Bind"
            )
            local v880 = false

            local _ = function() --[[ display ]] -- line: 5187
                -- upvalues:
                --  [1] MarkBind (copy)

                local Value_9 = MarkBind.Value

                return Value_9 ~= "" and Value_9:upper() or "Not set"
            end

            local _ = function(arg216) --[[ stopListening ]] -- line: 5192
                -- upvalues:
                --  [1] v880 (ref)
                --  [2] ContextActionService_1 (ref)
                --  [3] UIStroke_6 (copy)
                --  [4] v879 (copy)
                --  [5] KeyButton (copy)
                --  [6] MarkBind (copy)

                if not v880 then
                    return
                end

                v880 = false
                ContextActionService_1:UnbindAction("CrewMarkCapture")

                if UIStroke_6 and v879 then
                    UIStroke_6.Color = v879
                end

                local v882 = arg216
                local v883 = KeyButton

                if not v882 then
                    local Value_10 = MarkBind.Value
                    v882 = Value_10 ~= "" and Value_10:upper() or "Not set"
                end

                v883.Text = v882
            end

            local function capture(_, arg218, arg219) -- line: 5200
                -- upvalues:
                --  [1] v880 (ref)
                --  [2] ContextActionService_1 (ref)
                --  [3] UIStroke_6 (copy)
                --  [4] v879 (copy)
                --  [5] KeyButton (copy)
                --  [6] MarkBind (copy)
                --  [7] MainEvent_2 (ref)

                if arg218 ~= Enum.UserInputState.Begin or not v880 then
                    return Enum.ContextActionResult.Sink
                end

                local KeyCode = arg219.KeyCode

                if KeyCode == Enum.KeyCode.Escape then
                    if v880 then
                        v880 = false
                        ContextActionService_1:UnbindAction("CrewMarkCapture")

                        if UIStroke_6 and v879 then
                            UIStroke_6.Color = v879
                        end

                        local Value_11 = MarkBind.Value
                        local v884 = KeyButton
                        v884.Text = Value_11 ~= "" and Value_11:upper() or "Not set"
                    end
                elseif KeyCode == Enum.KeyCode.Backspace or KeyCode == Enum.KeyCode.Delete then
                    MainEvent_2:FireServer("Mark Bind", "")

                    if v880 then
                        v880 = false
                        ContextActionService_1:UnbindAction("CrewMarkCapture")

                        if UIStroke_6 and v879 then
                            UIStroke_6.Color = v879
                        end

                        KeyButton.Text = "Not set"
                    end
                elseif KeyCode ~= Enum.KeyCode.Unknown and pcall(function() -- line: 5210
                    -- upvalues:
                    --  [1] KeyCode (copy)

                    return Enum.KeyCode[KeyCode.Name:upper()]
                end) then
                    local v886 = KeyCode.Name:upper()
                    MainEvent_2:FireServer("Mark Bind", v886)

                    if v880 then
                        v880 = false
                        ContextActionService_1:UnbindAction("CrewMarkCapture")

                        if UIStroke_6 and v879 then
                            UIStroke_6.Color = v879
                        end

                        local v887 = v886
                        local v888 = KeyButton

                        if not v887 then
                            local Value_12 = MarkBind.Value
                            v887 = Value_12 ~= "" and Value_12:upper() or "Not set"
                        end

                        v888.Text = v887
                    end
                end

                return Enum.ContextActionResult.Sink
            end

            local Value_13 = MarkBind.Value
            KeyButton.Text = Value_13 ~= "" and Value_13:upper() or "Not set"
            MarkBind.Changed:Connect(function() -- line: 5219
                -- upvalues:
                --  [1] v880 (ref)
                --  [2] KeyButton (copy)
                --  [3] MarkBind (copy)

                if not v880 then
                    local Value_14 = MarkBind.Value
                    local v890 = KeyButton
                    v890.Text = Value_14 ~= "" and Value_14:upper() or "Not set"
                end
            end)
            KeyButton.MouseButton1Click:Connect(function() -- line: 5223
                -- upvalues:
                --  [1] v880 (ref)
                --  [2] ContextActionService_1 (ref)
                --  [3] UIStroke_6 (copy)
                --  [4] v879 (copy)
                --  [5] KeyButton (copy)
                --  [6] MarkBind (copy)
                --  [7] capture (copy)

                if v880 then
                    if not v880 then
                        return
                    end

                    v880 = false
                    ContextActionService_1:UnbindAction("CrewMarkCapture")

                    if UIStroke_6 and v879 then
                        UIStroke_6.Color = v879
                    end

                    local Value_15 = MarkBind.Value
                    local v892 = KeyButton
                    v892.Text = Value_15 ~= "" and Value_15:upper() or "Not set"

                    return
                else
                    v880 = true
                    KeyButton.Text = "Press key"

                    if UIStroke_6 then
                        UIStroke_6.Color = Color3.fromRGB(61, 220, 132)
                    end

                    ContextActionService_1:BindActionAtPriority(
                        "CrewMarkCapture",
                        capture,
                        false,
                        Enum.ContextActionPriority.High.Value + 1,
                        Enum.UserInputType.Keyboard
                    )

                    return
                end
            end)
            MainScreenGui.Crew.CrewFrame:GetPropertyChangedSignal("Visible"):Connect(function() -- line: 5234
                -- upvalues:
                --  [1] MainScreenGui (ref)
                --  [2] v880 (ref)
                --  [3] ContextActionService_1 (ref)
                --  [4] UIStroke_6 (copy)
                --  [5] v879 (copy)
                --  [6] KeyButton (copy)
                --  [7] MarkBind (copy)

                if not MainScreenGui.Crew.CrewFrame.Visible then
                    if not v880 then
                        return
                    end

                    v880 = false
                    ContextActionService_1:UnbindAction("CrewMarkCapture")

                    if UIStroke_6 and v879 then
                        UIStroke_6.Color = v879
                    end

                    local Value_16 = MarkBind.Value
                    local v896 = KeyButton
                    v896.Text = Value_16 ~= "" and Value_16:upper() or "Not set"
                end
            end)
        end)
        u69.MouseButton1Click:connect(function() -- line: 5240
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] LocalPlayer_1 (copy)
            --  [3] MainScreenGui (copy)

            if MainModule_m.CheckInCrew(LocalPlayer_1) then
                if MainScreenGui.Crew.CrewFrame.Visible then
                    MainScreenGui.Crew.CrewFrame.Visible = false

                    return
                end

                updateCrewStuff()

                return
            else
                if MainScreenGui.Crew.JoinFrame.Visible then
                    MainScreenGui.Crew.JoinFrame.Visible = false

                    return
                end

                MainScreenGui.Crew.JoinFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
                MainScreenGui.Crew.JoinFrame.Visible = true

                return
            end
        end)
        _ = MainScreenGui.Crew.ImageLabel.Image
        MainScreenGui.TopCrew.CloseButton.MouseButton1Click:Connect(function() -- line: 5259
            -- upvalues:
            --  [1] MainScreenGui (copy)

            task.spawn(Animatewhole, MainScreenGui.TopCrew)
        end)
        v758 = Enum.ThumbnailType.HeadShot
        local v900 = Enum.ThumbnailSize.Size420x420
        local v902 = game:GetService("Players")
        local UserId_2 = LocalPlayer_1.UserId
        local v903 = v758
        v758 = v900
        v902, _ = v902:GetUserThumbnailAsync(UserId_2, v903, v758)
        local Macro = MainScreenGui.Crew.BottomLeft.Macro
        local MouseLock = MainScreenGui.Crew.BottomLeft.MouseLock

        if game:GetService("UserInputService").TouchEnabled then
            Macro.Visible = true
            MouseLock.Visible = true
        else
            Macro.Visible = false
            MouseLock.Visible = false
        end

        local v912 = false

        if UserInputService_1.TouchEnabled == true then
            Macro.MouseButton1Click:Connect(function() -- line: 5282
                -- upvalues:
                --  [1] v912 (ref)

                v912 = not v912
            end)

            local function MobileShiftLock() -- line: 5286
                -- upvalues:
                --  [1] v912 (ref)
                --  [2] LocalPlayer_1 (copy)

                if v912 == true then
                    local Character_1 = LocalPlayer_1.Character

                    if Character_1 ~= nil then
                        local Head = Character_1:FindFirstChild("Head")
                        local HumanoidRootPart = Character_1:FindFirstChild("HumanoidRootPart")
                        local Humanoid_14 = Character_1:FindFirstChild("Humanoid")
                        local CurrentCamera_6 = workspace.CurrentCamera

                        if HumanoidRootPart ~= nil and Humanoid_14.Sit == false then
                            local LookVector = CurrentCamera_6.CFrame.LookVector
                            HumanoidRootPart.CFrame = CFrame.new(HumanoidRootPart.Position) * CFrame.Angles(
                                0,
                                math.atan2(-LookVector.X, -LookVector.Z),
                                0
                            )
                        end

                        if Head ~= nil then
                            local Magnitude_1 = (CurrentCamera_6.Focus.p - CurrentCamera_6.CoordinateFrame.p).magnitude
                        end
                    end
                end
            end

            RunService_1:BindToRenderStep("MobileShiftLock", 40, MobileShiftLock)
        end

        MainEvent_2.OnClientEvent:Connect(function(arguments) -- line: 5311
            -- upvalues:
            --  [1] MainScreenGui (copy)

            if arguments == "HitMarkerReached" and _G.HitMarkers ~= false then
                MainScreenGui.Aim.HitMarker.Visible = true
                local Sound_1 = Instance.new("Sound")
                Sound_1.SoundId = "rbxassetid://102430607507222"
                Sound_1.Volume = 0.6
                Sound_1.Parent = script
                Sound_1:Play()
                game.Debris:AddItem(Sound_1, 0.6)
                task.delay(0.1, function() -- line: 5321
                    -- upvalues:
                    --  [1] MainScreenGui (ref)

                    MainScreenGui.Aim.HitMarker.Visible = false
                end)
            end
        end)
        MainEvent_2.OnClientEvent:Connect(function(arg221, arg222, arg223) -- line: 5328
            -- upvalues:
            --  [1] MainScreenGui (copy)

            if arg221 == "Notify" then
                local TextLabel_6 = Instance.new("TextLabel")
                TextLabel_6.Size = UDim2.new(0.992, 0, 0.04, 0)
                TextLabel_6.TextColor3 = Color3.new(1, 1, 1)
                TextLabel_6.BackgroundTransparency = 1
                TextLabel_6.TextStrokeTransparency = 0.2
                TextLabel_6.TextScaled = true
                TextLabel_6.Text = arg222
                TextLabel_6.Name = arg222
                TextLabel_6.Parent = MainScreenGui.Notifications
                TextLabel_6.Visible = true
                task.delay(arg223, function() -- line: 5340
                    -- upvalues:
                    --  [1] TextLabel_6 (copy)

                    game.TweenService:Create(
                        TextLabel_6,
                        TweenInfo.new(0.8, Enum.EasingStyle.Exponential),
                        { TextTransparency = 1, TextStrokeTransparency = 1 }
                    ):Play().Completed:Connect(function() -- line: 5345
                        -- upvalues:
                        --  [1] TextLabel_6 (ref)

                        TextLabel_6:Destroy()
                    end)
                end)
            end
        end)
        local v918 = pairs
        local Crew_3 = MainScreenGui.Crew.BottomLeft

        for _, val_67 in v918(Crew_3:GetChildren()) do
            local v919 = val_67:IsA("ImageButton")
            local Name_9 = val_67.Name
            local Name_10 = val_67.Name

            if v919 and Name_9 ~= "Macro" and Name_10 ~= "MouseLock" then
                val_67.MouseEnter:Connect(function() -- line: 5354
                    -- upvalues:
                    --  [1] val_67 (copy)

                    game.TweenService:Create(
                        val_67,
                        TweenInfo.new(0.7, Enum.EasingStyle.Exponential),
                        { Rotation = 15, Size = UDim2.new(0, 33, 0, 33) }
                    ):Play()
                end)
                val_67.MouseLeave:Connect(function() -- line: 5360
                    -- upvalues:
                    --  [1] val_67 (copy)

                    game.TweenService:Create(
                        val_67,
                        TweenInfo.new(0.7, Enum.EasingStyle.Exponential),
                        { Rotation = 0, Size = UDim2.new(0, 31, 0, 31) }
                    ):Play()
                end)
            end
        end

        for _, child_14 in pairs(MainScreenGui.Crew.SecondLayer:GetChildren()) do
            if child_14:IsA("ImageButton") then
                child_14.MouseEnter:Connect(function() -- line: 5371
                    -- upvalues:
                    --  [1] child_14 (copy)

                    game.TweenService:Create(
                        child_14,
                        TweenInfo.new(0.7, Enum.EasingStyle.Exponential),
                        { Rotation = 15, Size = UDim2.new(0, 33, 0, 33) }
                    ):Play()
                end)
                child_14.MouseLeave:Connect(function() -- line: 5377
                    -- upvalues:
                    --  [1] child_14 (copy)

                    game.TweenService:Create(
                        child_14,
                        TweenInfo.new(0.7, Enum.EasingStyle.Exponential),
                        { Rotation = 0, Size = UDim2.new(0, 31, 0, 31) }
                    ):Play()
                end)
            end
        end

        local ActivatedConnection_4 = nil
        MainScreenGui.AnimationPack.Visible = true
        MainScreenGui.AnimationPlusPack.Visible = true
        MainScreenGui.AnimationPack.Activated:Connect(function() -- line: 5391
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] ActivatedConnection_4 (ref)

            MainScreenGui.AnimationPack.CloseButton.Visible = true
            MainScreenGui.AnimationPack.ScrollingFrame.Visible = true
            MainScreenGui.AnimationPlusPack.Visible = false
            MainScreenGui.AnimationPack.BackgroundTransparency = 1
            ActivatedConnection_4 = MainScreenGui.AnimationPack.CloseButton.Activated:Connect(function() -- line: 5397
                -- upvalues:
                --  [1] MainScreenGui (ref)
                --  [2] ActivatedConnection_4 (ref)

                MainScreenGui.AnimationPack.CloseButton.Visible = false
                MainScreenGui.AnimationPack.ScrollingFrame.Visible = false
                MainScreenGui.AnimationPlusPack.Visible = true
                MainScreenGui.AnimationPack.BackgroundTransparency = 0
                ActivatedConnection_4:Disconnect()
            end)
        end)
        local DataFolder_3 = LocalPlayer_1:WaitForChild("DataFolder")
        v900 = DataFolder_3

        if v900 then
            v900 = DataFolder_3:WaitForChild("Information")
        end

        local t_107 = { "Greet", "Lay", "Get Sturdy 2", "Macro", "Mark Bind" }
        local ContextActionService_2 = game:GetService("ContextActionService")
        local color_5 = Color3.fromRGB(61, 220, 132)
        local KeybindEditor = MainScreenGui.KeybindEditor
        local List = KeybindEditor.List
        local t_108 = {}
        local v928 = nil

        local function displayKey(arg224) -- line: 5425
            -- upvalues:
            --  [1] v900 (copy)

            local v929 = v900:FindFirstChild(arg224)
            local v930 = v929 and v929.Value or ""

            return v930 ~= "" and v930:upper() or "Not set"
        end

        local _ = function(arg225) --[[ stopListening ]] -- line: 5431
            -- upvalues:
            --  [1] v928 (ref)
            --  [2] ContextActionService_2 (copy)
            --  [3] t_108 (copy)
            --  [4] v900 (copy)

            local v932 = v928

            if not v932 then
                return
            end

            v928 = nil
            ContextActionService_2:UnbindAction("KeybindCapture")
            local v933 = t_108[v932]
            v933.stroke.Color = v933.strokeColor
            local v934 = arg225
            local Button_1 = v933.button

            if not v934 then
                local v935 = v900:FindFirstChild(v932)
                local v936 = v935 and v935.Value or ""
                v934 = v936 ~= "" and v936:upper() or "Not set"
            end

            Button_1.Text = v934
        end

        local _ = function(arg226) --[[ isValidKey ]] -- line: 5443
            if arg226 == Enum.KeyCode.Unknown then
                return false
            end

            return (pcall(function() -- line: 5447
                -- upvalues:
                --  [1] arg226 (copy)

                return Enum.KeyCode[arg226.Name:upper()]
            end))
        end

        local function captureInput(_, arg228, arg229) -- line: 5453
            -- upvalues:
            --  [1] v928 (ref)
            --  [2] ContextActionService_2 (copy)
            --  [3] t_108 (copy)
            --  [4] v900 (copy)
            --  [5] MainEvent_2 (copy)

            if arg228 ~= Enum.UserInputState.Begin or not v928 then
                return Enum.ContextActionResult.Sink
            end

            local v937 = v928
            local KeyCode_3 = arg229.KeyCode
            local v941

            if KeyCode_3 == Enum.KeyCode.Escape then
                local v938 = v928

                if v938 then
                    v928 = nil
                    ContextActionService_2:UnbindAction("KeybindCapture")
                    local v939 = t_108[v938]
                    v939.stroke.Color = v939.strokeColor
                    local Button_2 = v939.button
                    local v940 = v900:FindFirstChild(v938)
                    v941 = v940 and v940.Value or ""
                    Button_2.Text = v941 ~= "" and v941:upper() or "Not set"
                end
            else
                local v943

                if KeyCode_3 == Enum.KeyCode.Backspace or KeyCode_3 == Enum.KeyCode.Delete then
                    MainEvent_2:FireServer(v937, "")
                    v943 = v928

                    if v943 then
                        v928 = nil
                        ContextActionService_2:UnbindAction("KeybindCapture")
                        local v944 = t_108[v943]
                        v944.stroke.Color = v944.strokeColor
                        v944.button.Text = "Not set"
                    end
                else
                    if KeyCode_3 == Enum.KeyCode.Unknown then
                        v943 = false
                    else
                        local _ = Enum.KeyCode.Delete
                        v943 = pcall(function() -- line: 5447
                            -- upvalues:
                            --  [1] KeyCode_3 (copy)

                            return Enum.KeyCode[KeyCode_3.Name:upper()]
                        end)
                    end

                    if v943 then
                        v943 = KeyCode_3.Name:upper()
                        MainEvent_2:FireServer(v937, v943)
                        local v945 = v928

                        if v945 then
                            v928 = nil
                            ContextActionService_2:UnbindAction("KeybindCapture")
                            local v946 = t_108[v945]
                            v946.stroke.Color = v946.strokeColor
                            local v947 = v943
                            local Button_3 = v946.button

                            if not v947 then
                                v941 = v900:FindFirstChild(v945)
                                local v948 = v941 and v941.Value or ""
                                v947 = v948 ~= "" and v948:upper() or "Not set"
                            end

                            Button_3.Text = v947
                        end
                    end
                end
            end

            return Enum.ContextActionResult.Sink
        end

        local function startListening(arg230) -- line: 5472
            -- upvalues:
            --  [1] v928 (ref)
            --  [2] ContextActionService_2 (copy)
            --  [3] t_108 (copy)
            --  [4] v900 (copy)
            --  [5] color_5 (copy)
            --  [6] captureInput (copy)

            local v952

            if v928 == arg230 then
                local v949 = v928

                if not v949 then
                    return
                end

                v928 = nil
                ContextActionService_2:UnbindAction("KeybindCapture")
                local v950 = t_108[v949]
                v950.stroke.Color = v950.strokeColor
                local Button_4 = v950.button
                local v951 = v900:FindFirstChild(v949)
                v952 = v951 and v951.Value or ""
                Button_4.Text = v952 ~= "" and v952:upper() or "Not set"

                return
            else
                local v954 = v928

                if v954 then
                    v928 = nil
                    ContextActionService_2:UnbindAction("KeybindCapture")
                    local v955 = t_108[v954]
                    v955.stroke.Color = v955.strokeColor
                    local Button_5 = v955.button
                    local v956 = v900:FindFirstChild(v954)
                    v952 = v956 and v956.Value or ""
                    Button_5.Text = v952 ~= "" and v952:upper() or "Not set"
                end

                v928 = arg230
                local v958 = t_108[arg230]
                v958.button.Text = "Press key"
                v958.stroke.Color = color_5
                ContextActionService_2:BindActionAtPriority(
                    "KeybindCapture",
                    captureInput,
                    false,
                    Enum.ContextActionPriority.High.Value + 1,
                    Enum.UserInputType.Keyboard
                )

                return
            end
        end

        for _, val_68 in ipairs(t_107) do
            local KeyButton_1 = "Row_" .. val_68:gsub(" ", "")
            local v962 = List:FindFirstChild(KeyButton_1)
            local v963 = v900:FindFirstChild(val_68)

            if v962 and v963 then
                local KeyButton_1 = v962.KeyButton
                local UIStroke_7 = KeyButton_1.UIStroke
                local t_109 = {
                    button = KeyButton_1,
                    stroke = UIStroke_7,
                    strokeColor = UIStroke_7.Color
                }
                t_108[val_68] = t_109
                t_109 = displayKey
                local v964 = t_109(val_68)
                KeyButton_1.Text = v964
                v963.Changed:Connect(function() -- line: 5493
                    -- upvalues:
                    --  [1] v928 (ref)
                    --  [2] val_68 (copy)
                    --  [3] KeyButton_1 (copy)
                    --  [4] v900 (copy)

                    if v928 ~= val_68 then
                        local v965 = KeyButton_1
                        local v966 = v900:FindFirstChild(val_68)
                        local v967 = v966 and v966.Value or ""
                        v965.Text = v967 ~= "" and v967:upper() or "Not set"
                    end
                end)
                KeyButton_1.MouseButton1Click:Connect(function() -- line: 5498
                    -- upvalues:
                    --  [1] startListening (copy)
                    --  [2] val_68 (copy)

                    startListening(val_68)
                end)
            end
        end

        KeybindEditor.ResetButton.MouseButton1Click:Connect(function() -- line: 5504
            -- upvalues:
            --  [1] v928 (ref)
            --  [2] ContextActionService_2 (copy)
            --  [3] t_108 (copy)
            --  [4] v900 (copy)
            --  [5] MainEvent_2 (copy)

            local v969 = v928

            if v969 then
                v928 = nil
                ContextActionService_2:UnbindAction("KeybindCapture")
                local v970 = t_108[v969]
                v970.stroke.Color = v970.strokeColor
                local Button_6 = v970.button
                local v971 = v900:FindFirstChild(v969)
                local v972 = v971 and v971.Value or ""
                Button_6.Text = v972 ~= "" and v972:upper() or "Not set"
            end

            MainEvent_2:FireServer("ResetKeyBinds")
        end)
        KeybindEditor:GetPropertyChangedSignal("Visible"):Connect(function() -- line: 5509
            -- upvalues:
            --  [1] KeybindEditor (copy)
            --  [2] v928 (ref)
            --  [3] ContextActionService_2 (copy)
            --  [4] t_108 (copy)
            --  [5] v900 (copy)

            if not KeybindEditor.Visible then
                local v974 = v928

                if not v974 then
                    return
                end

                v928 = nil
                ContextActionService_2:UnbindAction("KeybindCapture")
                local v975 = t_108[v974]
                v975.stroke.Color = v975.strokeColor
                local Button_7 = v975.button
                local v976 = v900:FindFirstChild(v974)
                local v977 = v976 and v976.Value or ""
                Button_7.Text = v977 ~= "" and v977:upper() or "Not set"
            end
        end)
        local AnimationPack = script:WaitForChild("AnimationPack")

        for _, child_15 in pairs(AnimationPack:GetChildren()) do
            if child_15:IsA("Animation") then
                t_4[child_15.Name] = Humanoid:LoadAnimation(child_15)
            end
        end

        for _, child_16 in MainScreenGui.AnimationPack.ScrollingFrame:GetChildren() do
            if child_16:IsA("TextButton") then
                child_16.Activated:Connect(function() -- line: 5525
                    -- upvalues:
                    --  [1] t_3 (copy)
                    --  [2] LocalPlayer_1 (copy)
                    --  [3] MainEvent_2 (copy)
                    --  [4] child_16 (copy)
                    --  [5] t_4 (copy)

                    if t_3[LocalPlayer_1.Name .. "AnimationPack"] then
                        return
                    end

                    t_3[LocalPlayer_1.Name .. "AnimationPack"] = true
                    MainEvent_2:FireServer("AnimationPack", child_16.Text)
                    local Text_4 = child_16.Text

                    if t_4[Text_4] and LocalPlayer_1.Character then
                        local Humanoid_15 = LocalPlayer_1.Character:FindFirstChildOfClass(
                            "Humanoid"
                        )
                        local v987 = t_4[Text_4]

                        if not LocalPlayer_1.Character.BodyEffects["K.O"].Value then
                            for _, val_69 in Humanoid_15:GetPlayingAnimationTracks(), nil, nil do
                                if table.find(
                                    { "Dance1", "Dance2", "Greet", "Lay", "Lean", "Boxing" },
                                    val_69.Name
                                ) then
                                    val_69:Stop()
                                end
                            end

                            v987:Play()
                            local MoveDirectionChangedConnection = nil
                            MoveDirectionChangedConnection = Humanoid_15:GetPropertyChangedSignal(
                                "MoveDirection"
                            ):Connect(function() -- line: 5541
                                -- upvalues:
                                --  [1] Humanoid_15 (copy)
                                --  [2] v987 (copy)
                                --  [3] MoveDirectionChangedConnection (ref)

                                if Humanoid_15.MoveDirection.Magnitude > 0 then
                                    v987:Stop()
                                    MoveDirectionChangedConnection:Disconnect()
                                end
                            end)
                        end
                    end

                    wait(1)
                    local Name_12 = LocalPlayer_1.Name
                    t_3[Name_12 .. "AnimationPack"] = nil
                end)
            end
        end

        UserInputService_1.InputBegan:Connect(function(
            input_2: InputObject,
            gameProcessedEvent_2: boolean
        ) -- line: 5555
            -- upvalues:
            --  [1] t_107 (copy)
            --  [2] v900 (copy)
            --  [3] t_4 (copy)
            --  [4] LocalPlayer_1 (copy)
            --  [5] t_3 (copy)
            --  [6] MainEvent_2 (copy)

            if gameProcessedEvent_2 then
                return
            end

            local v1002, v1008, v996

            for _, val_70 in pairs(t_107) do
                local v991 = v900

                if v991 then
                    v991 = v900:FindFirstChild(val_70)
                end

                if v991 and v991.Value and v991.Value ~= "" and input_2.KeyCode == Enum.KeyCode[v991.Value] then
                    if val_70 == "Greet" then
                        if not t_4.Greet or not LocalPlayer_1.Character then
                            break
                        end

                        if t_3[LocalPlayer_1.Name .. "AnimationPack"] then
                            return
                        end

                        local Name_13 = LocalPlayer_1.Name
                        t_3[Name_13 .. "AnimationPack"] = true
                        MainEvent_2:FireServer("AnimationPack", "Greet")
                        local Greet = t_4.Greet
                        local Humanoid_16 = LocalPlayer_1.Character:FindFirstChildOfClass(
                            "Humanoid"
                        )

                        if not LocalPlayer_1.Character.BodyEffects["K.O"].Value then
                            for _, val_71 in Humanoid_16:GetPlayingAnimationTracks(), nil, nil do
                                if table.find(
                                    {
                                        "Dance1",
                                        "Take The L",
                                        "Dance2",
                                        "Greet",
                                        "Lay",
                                        "Lean",
                                        "Boxing"
                                    },
                                    val_71.Name
                                ) then
                                    val_71:Stop()
                                end
                            end

                            Greet:Play()
                            v996 = nil
                            v996 = Humanoid_16:GetPropertyChangedSignal("MoveDirection"):Connect(
                                function() -- line: 5578
                                    -- upvalues:
                                    --  [1] Humanoid_16 (copy)
                                    --  [2] Greet (copy)
                                    --  [3] v996 (ref)

                                    if Humanoid_16.MoveDirection.Magnitude > 0 then
                                        Greet:Stop()
                                        v996:Disconnect()
                                    end
                                end
                            )
                        end

                        wait(1)
                        t_3[LocalPlayer_1.Name .. "AnimationPack"] = nil

                        return
                    elseif val_70 == "Lay" then
                        if not t_4.Lay or not LocalPlayer_1.Character then
                            break
                        end

                        if t_3[LocalPlayer_1.Name .. "AnimationPack"] then
                            return
                        end

                        local Name_14 = LocalPlayer_1.Name
                        t_3[Name_14 .. "AnimationPack"] = true
                        MainEvent_2:FireServer("AnimationPack", "Lay")
                        local Lay = t_4.Lay
                        local Humanoid_17 = LocalPlayer_1.Character:FindFirstChildOfClass(
                            "Humanoid"
                        )

                        if not LocalPlayer_1.Character.BodyEffects["K.O"].Value then
                            for _, val_72 in Humanoid_17:GetPlayingAnimationTracks(), nil, nil do
                                if table.find(
                                    {
                                        "Dance1",
                                        "Take The L",
                                        "Dance2",
                                        "Greet",
                                        "Lay",
                                        "Lean",
                                        "Boxing"
                                    },
                                    val_72.Name
                                ) then
                                    val_72:Stop()
                                end
                            end

                            Lay:Play()
                            v1002 = nil
                            v1002 = Humanoid_17:GetPropertyChangedSignal("MoveDirection"):Connect(
                                function() -- line: 5603
                                    -- upvalues:
                                    --  [1] Humanoid_17 (copy)
                                    --  [2] Lay (copy)
                                    --  [3] v1002 (ref)

                                    if Humanoid_17.MoveDirection.Magnitude > 0 then
                                        Lay:Stop()
                                        v1002:Disconnect()
                                    end
                                end
                            )
                        end

                        wait(1)
                        t_3[LocalPlayer_1.Name .. "AnimationPack"] = nil

                        return
                    elseif val_70 == "Get Sturdy 2" then
                        if not t_4["Get Sturdy 2"] or not LocalPlayer_1.Character then
                            break
                        end

                        if t_3[LocalPlayer_1.Name .. "AnimationPackPlus"] then
                            return
                        end

                        local Name_15 = LocalPlayer_1.Name
                        t_3[Name_15 .. "AnimationPackPlus"] = true
                        MainEvent_2:FireServer("AnimationPack2", "Get Sturdy 2")
                        local GetSturdy2 = t_4["Get Sturdy 2"]
                        local Humanoid_18 = LocalPlayer_1.Character:FindFirstChildOfClass(
                            "Humanoid"
                        )

                        if not LocalPlayer_1.Character.BodyEffects["K.O"].Value then
                            for _, val_73 in Humanoid_18:GetPlayingAnimationTracks(), nil, nil do
                                if table.find(
                                    {
                                        "Caramelldancen",
                                        "Shuffle",
                                        "The Floss",
                                        "Get Sturdy 2",
                                        "The Griddy",
                                        "Get Sturdy"
                                    },
                                    val_73.Name
                                ) then
                                    val_73:Stop()
                                end
                            end

                            GetSturdy2:Play()
                            v1008 = nil
                            v1008 = Humanoid_18:GetPropertyChangedSignal("MoveDirection"):Connect(
                                function() -- line: 5628
                                    -- upvalues:
                                    --  [1] Humanoid_18 (copy)
                                    --  [2] GetSturdy2 (copy)
                                    --  [3] v1008 (ref)

                                    if Humanoid_18.MoveDirection.Magnitude > 0 then
                                        GetSturdy2:Stop()
                                        v1008:Disconnect()
                                    end
                                end
                            )
                        end

                        wait(1)
                        t_3[LocalPlayer_1.Name .. "AnimationPackPlus"] = nil

                        return
                    else
                        if val_70 ~= "Mark Bind" then
                            break
                        end

                        PlaceCrewMark(false)

                        return
                    end
                end
            end
        end)
        MainScreenGui.AnimationPlusPack.Activated:Connect(function() -- line: 5647
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] ActivatedConnection_4 (ref)

            MainScreenGui.AnimationPlusPack.CloseButton.Visible = true
            MainScreenGui.AnimationPlusPack.ScrollingFrame.Visible = true
            MainScreenGui.AnimationPack.Visible = false
            MainScreenGui.AnimationPlusPack.BackgroundTransparency = 1
            ActivatedConnection_4 = MainScreenGui.AnimationPlusPack.CloseButton.Activated:Connect(
                function() -- line: 5652
                    -- upvalues:
                    --  [1] MainScreenGui (ref)
                    --  [2] ActivatedConnection_4 (ref)

                    MainScreenGui.AnimationPlusPack.CloseButton.Visible = false
                    MainScreenGui.AnimationPlusPack.ScrollingFrame.Visible = false
                    MainScreenGui.AnimationPack.Visible = true
                    MainScreenGui.AnimationPlusPack.BackgroundTransparency = 0
                    ActivatedConnection_4:Disconnect()
                end
            )
        end)
        local AnimationPlusPack = script:WaitForChild("AnimationPlusPack")

        for _, child_17 in pairs(AnimationPlusPack:GetChildren()) do
            if child_17:IsA("Animation") then
                t_4[child_17.Name] = Humanoid:LoadAnimation(child_17)
            end
        end

        for _, child_18 in MainScreenGui.AnimationPlusPack.ScrollingFrame:GetChildren() do
            if child_18:IsA("TextButton") then
                child_18.Activated:Connect(function() -- line: 5670
                    -- upvalues:
                    --  [1] t_3 (copy)
                    --  [2] LocalPlayer_1 (copy)
                    --  [3] MainEvent_2 (copy)
                    --  [4] child_18 (copy)
                    --  [5] t_4 (copy)

                    if t_3[LocalPlayer_1.Name .. "AnimationPackPlus"] then
                        return
                    end

                    t_3[LocalPlayer_1.Name .. "AnimationPackPlus"] = true
                    MainEvent_2:FireServer("AnimationPack2", child_18.Text)
                    local Text_5 = child_18.Text

                    if t_4[Text_5] and LocalPlayer_1.Character then
                        local Humanoid_19 = LocalPlayer_1.Character:FindFirstChildOfClass(
                            "Humanoid"
                        )
                        local v1017 = t_4[Text_5]

                        if not LocalPlayer_1.Character.BodyEffects["K.O"].Value then
                            for _, val_74 in Humanoid_19:GetPlayingAnimationTracks(), nil, nil do
                                if table.find(
                                    {
                                        "Caramelldancen",
                                        "Shuffle",
                                        "The Floss",
                                        "Get Sturdy 2",
                                        "The Griddy",
                                        "Get Sturdy"
                                    },
                                    val_74.Name
                                ) then
                                    val_74:Stop()
                                end
                            end

                            v1017:Play()
                            local MoveDirectionChangedConnection_1 = nil
                            MoveDirectionChangedConnection_1 = Humanoid_19:GetPropertyChangedSignal(
                                "MoveDirection"
                            ):Connect(function() -- line: 5686
                                -- upvalues:
                                --  [1] Humanoid_19 (copy)
                                --  [2] v1017 (copy)
                                --  [3] MoveDirectionChangedConnection_1 (ref)

                                if Humanoid_19.MoveDirection.Magnitude > 0 then
                                    v1017:Stop()
                                    MoveDirectionChangedConnection_1:Disconnect()
                                end
                            end)
                        end
                    end

                    wait(1)
                    local Name_17 = LocalPlayer_1.Name
                    t_3[Name_17 .. "AnimationPackPlus"] = nil
                end)
            end
        end

        pcall(function() -- line: 5700
            for _, child_19 in pairs(workspace.Players:GetChildren()) do
                if child_19.LowerTorso:FindFirstChild("BOOMBOXSOUND") then
                    child_19.LowerTorso.BOOMBOXSOUND.Volume = 0.5
                end
            end
        end)
        workspace.Players.DescendantAdded:Connect(function(_) -- line: 5707
        end)
        wait()
        local _ = game.Players.LocalPlayer
        local _ = game.ReplicatedStorage.MainEvent
        wait()
        local LocalPlayer_2 = game.Players.LocalPlayer
        local MainEvent_3 = game.ReplicatedStorage.MainEvent
        LocalPlayer_2.Chatted:connect(function(arg234) -- line: 5724
            -- upvalues:
            --  [1] LocalPlayer_2 (copy)
            --  [2] MainEvent_3 (copy)

            local VoiceChatService = game:GetService("VoiceChatService")

            if
                arg234 == "/e joinvc"
                and (VoiceChatService:IsVoiceEnabledForUserIdAsync(LocalPlayer_2.UserId) or LocalPlayer_2.UserId == 0)
            then
                MainEvent_3:FireServer("JoinVCServer")

                return
            end
        end)

        repeat
            wait()
        until _G.Reduce_Lag ~= nil

        local MouseLock_1 = game.Players.LocalPlayer.PlayerGui.MainScreenGui.Crew.BottomLeft.MouseLock
        local v1025 = false
        MouseLock_1.MouseButton1Click:Connect(function() -- line: 5743
            -- upvalues:
            --  [1] v1025 (ref)
            --  [2] MouseLock_1 (copy)

            if v1025 == false then
                MouseLock_1.ImageColor3 = Color3.new(0, 0.815686, 1)
                v1025 = true

                return
            end

            if v1025 == true then
                MouseLock_1.ImageColor3 = Color3.new(255, 255, 255)
                v1025 = false
            end
        end)
        MainScreenGui.Crew.BottomLeft.Settings.MouseButton1Click:connect(function() -- line: 5753
            -- upvalues:
            --  [1] Settings (copy)

            Settings.Visible = not Settings.Visible
        end)

        if _G.STOMPEFFECTS_ENABLED == nil then
            repeat
                task.wait()
            until _G.STOMPEFFECTS_ENABLED ~= nil
        end

        if _G.STREAKTAGS_ENABLED == nil then
            repeat
                task.wait()
            until _G.STREAKTAGS_ENABLED ~= nil
        end

        local t_115 = {}
        t_115[true] = {
            Track = Color3.fromRGB(61, 220, 132),
            Stroke = Color3.fromRGB(61, 220, 132),
            Knob = Color3.fromRGB(7, 20, 12),
            Position = UDim2.new(0, 21, 0.5, 0)
        }
        t_115[false] = {
            Track = Color3.fromRGB(30, 30, 30),
            Stroke = Color3.fromRGB(60, 60, 60),
            Knob = Color3.fromRGB(130, 130, 130),
            Position = UDim2.new(0, 3, 0.5, 0)
        }
        local tweenInfo_56 = TweenInfo.new(0.2, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut)
        local tweenInfo_57 = TweenInfo.new(0.2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
        local color_6 = Color3.fromRGB(255, 255, 255)
        local color_7 = Color3.fromRGB(160, 160, 160)
        local t_178 = { Skinny = "Normal", Normal = "Big", Big = "Skinny" }
        local ScrollingFrame_2 = Settings.ScrollingFrame
        local AllButtons = Settings.Categories.AllButtons
        local Gameplay = ScrollingFrame_2.Gameplay
        local Environment = ScrollingFrame_2.Environment
        local Sounds = ScrollingFrame_2.Sounds
        local Passes = ScrollingFrame_2.Passes
        local v1029 = false
        local v1030 = nil
        local ColorCorrection = Lighting:WaitForChild("ColorCorrection")
        local v1031 = false
        local v1032 = nil
        local t_118 = { EnvironmentDiffuseScale = 1, EnvironmentSpecularScale = 1 }
        local tweenInfo_58 = TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
        local t_119 = {}
        local v1033 = 0

        local function isReflectiveSurface(arg235) -- line: 5819
            if
                not arg235.Parent
                or not arg235:IsA("BasePart")
                or arg235:IsA("Terrain")
                or arg235.Transparency > 0.4
                or arg235.Reflectance > 0
            then
                return false
            end

            local Size_2 = arg235.Size
            local minimum_5 = math.min(Size_2.X, Size_2.Y, Size_2.Z)
            local maximum_1 = math.max(Size_2.X, Size_2.Y, Size_2.Z)
            local v1034 = Size_2.X + Size_2.Y + Size_2.Z - minimum_5 - maximum_1

            if v1034 * maximum_1 < 150 or minimum_5 > v1034 * 0.5 then
                return false
            end

            local Model = arg235:FindFirstAncestorOfClass("Model")

            if Model and Model:FindFirstChildOfClass("Humanoid") then
                return false
            end

            return true
        end

        local _ = function(arg236) --[[ setMultiShaderReflections ]] -- line: 5840
            -- upvalues:
            --  [1] v1033 (ref)
            --  [2] t_119 (copy)
            --  [3] isReflectiveSurface (copy)

            v1033 += 1
            local v1035 = v1033
            task.spawn(function() -- line: 5843
                -- upvalues:
                --  [1] arg236 (copy)
                --  [2] v1035 (copy)
                --  [3] v1033 (ref)
                --  [4] t_119 (ref)
                --  [5] isReflectiveSurface (ref)

                local v1036

                if arg236 then
                    while true do
                        if _G.Reduce_LagParts_Ready then
                            break
                        end

                        task.wait(0.5)

                        if v1035 == v1033 then
                            continue
                        end

                        return
                    end

                    v1036 = 0

                    for _, val_75 in pairs(_G.Reduce_LagParts) do
                        if v1035 ~= v1033 then
                            return
                        else
                            local v1037 = val_75[1]

                            if t_119[v1037] == nil and isReflectiveSurface(v1037) then
                                t_119[v1037] = v1037.Reflectance
                                v1037.Reflectance = 0.25
                            end

                            v1036 += 1

                            if v1036 % 400 == 0 then
                                task.wait()
                            end
                        end
                    end

                    return
                end

                v1036 = 0

                for key_104, val_76 in pairs(t_119) do
                    if v1035 ~= v1033 then
                        return
                    end

                    t_119[key_104] = nil

                    if key_104.Parent then
                        key_104.Reflectance = val_76
                    end

                    v1036 += 1

                    if v1036 % 400 == 0 then
                        task.wait()
                    end
                end
            end)
        end

        local function applyMultiShader() -- line: 5884
            -- upvalues:
            --  [1] v1031 (ref)
            --  [2] Lighting (copy)
            --  [3] v1032 (ref)
            --  [4] v1033 (ref)
            --  [5] t_119 (copy)
            --  [6] isReflectiveSurface (copy)
            --  [7] TweenService (copy)
            --  [8] tweenInfo_58 (copy)
            --  [9] t_118 (copy)

            local v1038 = v1031 and _G.Reduce_Lag ~= true
            local v1039 = Lighting:FindFirstChild("MultiShaderGrade")

            if v1038 then
                if not v1032 then
                    v1032 = {
                        EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
                        EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale
                    }
                    v1033 += 1
                    local v1040 = v1033
                    local v1041 = true
                    task.spawn(function() -- line: 5843
                        -- upvalues:
                        --  [1] v1041 (copy)
                        --  [2] v1040 (copy)
                        --  [3] v1033 (ref)
                        --  [4] t_119 (ref)
                        --  [5] isReflectiveSurface (ref)

                        local v1042

                        if v1041 then
                            while true do
                                if _G.Reduce_LagParts_Ready then
                                    break
                                end

                                task.wait(0.5)

                                if v1040 == v1033 then
                                    continue
                                end

                                return
                            end

                            v1042 = 0

                            for _, val_77 in pairs(_G.Reduce_LagParts) do
                                if v1040 ~= v1033 then
                                    return
                                else
                                    local v1043 = val_77[1]

                                    if t_119[v1043] == nil and isReflectiveSurface(v1043) then
                                        t_119[v1043] = v1043.Reflectance
                                        v1043.Reflectance = 0.25
                                    end

                                    v1042 += 1

                                    if v1042 % 400 == 0 then
                                        task.wait()
                                    end
                                end
                            end

                            return
                        end

                        v1042 = 0

                        for key_106, val_78 in pairs(t_119) do
                            if v1040 ~= v1033 then
                                return
                            end

                            t_119[key_106] = nil

                            if key_106.Parent then
                                key_106.Reflectance = val_78
                            end

                            v1042 += 1

                            if v1042 % 400 == 0 then
                                task.wait()
                            end
                        end
                    end)
                end

                if not v1039 then
                    v1039 = Instance.new("ColorCorrectionEffect")
                    v1039.Name = "MultiShaderGrade"
                    v1039.Contrast = 0
                    v1039.Saturation = 0
                    v1039.Parent = Lighting
                end

                TweenService:Create(Lighting, tweenInfo_58, t_118):Play()
                TweenService:Create(v1039, tweenInfo_58, { Contrast = 0.1, Saturation = 0.12 }):Play()

                return
            end

            if v1032 then
                TweenService:Create(Lighting, tweenInfo_58, v1032):Play()
                v1032 = nil
                v1033 += 1
                local v1044 = v1033
                local v1045 = false
                task.spawn(function() -- line: 5843
                    -- upvalues:
                    --  [1] v1045 (copy)
                    --  [2] v1044 (copy)
                    --  [3] v1033 (ref)
                    --  [4] t_119 (ref)
                    --  [5] isReflectiveSurface (ref)

                    local v1046

                    if v1045 then
                        while true do
                            if _G.Reduce_LagParts_Ready then
                                break
                            end

                            task.wait(0.5)

                            if v1044 == v1033 then
                                continue
                            end

                            return
                        end

                        v1046 = 0

                        for _, val_79 in pairs(_G.Reduce_LagParts) do
                            if v1044 ~= v1033 then
                                return
                            else
                                local v1047 = val_79[1]

                                if t_119[v1047] == nil and isReflectiveSurface(v1047) then
                                    t_119[v1047] = v1047.Reflectance
                                    v1047.Reflectance = 0.25
                                end

                                v1046 += 1

                                if v1046 % 400 == 0 then
                                    task.wait()
                                end
                            end
                        end

                        return
                    end

                    v1046 = 0

                    for key_108, val_80 in pairs(t_119) do
                        if v1044 ~= v1033 then
                            return
                        end

                        t_119[key_108] = nil

                        if key_108.Parent then
                            key_108.Reflectance = val_80
                        end

                        v1046 += 1

                        if v1046 % 400 == 0 then
                            task.wait()
                        end
                    end
                end)

                if v1039 then
                    TweenService:Create(v1039, tweenInfo_58, { Contrast = 0, Saturation = 0 }):Play()
                end
            end
        end

        local Slider_m = require(ReplicatedStorage_1.Modules.Slider)
        local v1049 = ReplicatedStorage_1.RemoteFunction.RemoteFunction:InvokeServer(
            "REQUEST_SETTINGS_DATA"
        )
        local v1050 = if type(v1049) == "table" and type(v1049.Settings) == "table" then v1049.Settings else {}
        local v1051 = tonumber(v1050.SoundVolume) or 1
        local UIScale = Settings:FindFirstChildOfClass("UIScale")

        if UIScale then
            local function fitSettings() -- line: 5923
                -- upvalues:
                --  [1] CurrentCamera_1 (copy)
                --  [2] Settings (copy)
                --  [3] UserInputService_1 (copy)
                --  [4] UIScale (copy)

                local ViewportSize_5 = CurrentCamera_1.ViewportSize
                local v1052 = UserInputService_1.TouchEnabled
                local v1053 = ViewportSize_5.X * 0.8 / Settings.Size.X.Offset
                local v1054 = ViewportSize_5.Y * 0.74 / Settings.Size.Y.Offset

                if v1052 then
                    v1052 = not UserInputService_1.KeyboardEnabled
                end

                local v1055 = UIScale
                local minimum_6 = math.min(v1053, v1054)
                v1055.Scale = math.clamp(minimum_6, 0.4, if v1052 then 0.86 else 1.15)
            end

            fitSettings()
            CurrentCamera_1:GetPropertyChangedSignal("ViewportSize"):Connect(fitSettings)
        end

        local t_121 = setmetatable({}, { __mode = "k" })

        local function getSnowFolders() -- line: 5937
            local t_122 = {}
            local MAP = workspace:FindFirstChild("MAP")

            if MAP then
                for _, val_81 in ipairs(MAP:GetChildren()) do
                    if val_81.Name == "Model" then
                        local Snow = val_81:FindFirstChild("Snow")

                        if Snow and Snow:IsA("Folder") then
                            table.insert(t_122, Snow)
                        end
                    end
                end
            end

            return t_122
        end

        local _ = function(arg237, arg238) --[[ applySnowEmitter ]] -- line: 5953
            -- upvalues:
            --  [1] t_121 (copy)

            if t_121[arg237] == nil then
                t_121[arg237] = arg237.Enabled
            end

            if arg238 then
                arg237.Enabled = false
                arg237:Clear()

                return
            end

            arg237.Enabled = t_121[arg237]
        end

        local t_123 = {}

        local function setSnowDisabled(arg239) -- line: 5965
            -- upvalues:
            --  [1] t_123 (copy)
            --  [2] getSnowFolders (copy)
            --  [3] t_121 (copy)

            for _, val_82 in ipairs(t_123) do
                val_82:Disconnect()
            end

            table.clear(t_123)

            for _, val_83 in ipairs((getSnowFolders())) do
                for _, val_84 in ipairs(val_83:GetDescendants()) do
                    if val_84:IsA("ParticleEmitter") then
                        if t_121[val_84] == nil then
                            t_121[val_84] = val_84.Enabled
                        end

                        if arg239 then
                            val_84.Enabled = false
                            val_84:Clear()
                        else
                            val_84.Enabled = t_121[val_84]
                        end
                    end
                end

                if arg239 then
                    table.insert(t_123, val_83.DescendantAdded:Connect(function(
                        descendant_9: Instance
                    ) -- line: 5977
                        -- upvalues:
                        --  [1] t_121 (ref)

                        if descendant_9:IsA("ParticleEmitter") then
                            if t_121[descendant_9] == nil then
                                t_121[descendant_9] = descendant_9.Enabled
                            end

                            descendant_9.Enabled = false
                            descendant_9:Clear()
                        end
                    end))
                end
            end
        end

        local t_124 = {
            DisableSnow = {
                Type = "Toggler",
                Path = Gameplay.DisableSnow,
                Command = function(arg241) --[[ Command ]] -- line: 5990
                    -- upvalues:
                    --  [1] setSnowDisabled (copy)

                    setSnowDisabled(arg241)
                end
            },
            AutoSprint = {
                Type = "Toggler",
                Path = Gameplay.AutoSprint,
                Command = function(arg242) --[[ Command ]] -- line: 5997
                    _G.AutoSprint = arg242
                end
            },
            Hitmarker = {
                Type = "Toggler",
                Path = Gameplay.Hitmarker,
                Command = function(arg243) --[[ Command ]] -- line: 6004
                    _G.HitMarkers = arg243
                end
            },
            BulletType = {
                Type = "Toggler",
                Path = Gameplay.Bullets,
                Command = function(arg244) --[[ Command ]] -- line: 6011
                    _G.BulletType = arg244
                end
            },
            BloodEffects = {
                Type = "Toggler",
                Path = Gameplay.BloodEffects,
                Command = function(arg245) --[[ Command ]] -- line: 6018
                    _G.BloodEffectsEnabled = arg245
                end
            },
            ShowDamage = {
                Type = "Toggler",
                Path = Gameplay.ShowDamage,
                Command = function(arg246) --[[ Command ]] -- line: 6025
                    _G.ShowDamageNumbers = arg246
                end
            },
            StompFX = {
                Type = "Toggler",
                Path = Gameplay.StompFX,
                Command = function(arg247) --[[ Command ]] -- line: 6032
                    _G.STOMPEFFECTS_ENABLED = arg247
                end
            },
            StretchRes = nil,
            AutoReload = nil,
            Headless = nil,
            Korblox = nil,
            Tracers = nil,
            StreakTags = nil,
            ShowOwnUsername = nil,
            HidePlayerEmojis = nil,
            Seats = nil,
            AntiMacroFling = nil,
            FOV = nil,
            Delay = nil,
            KeyBindsEditor = nil,
            ColorCorrection = nil,
            Shadows = nil,
            MultiShader = nil,
            LowGFX = nil,
            DayNight = nil,
            KillSounds = nil,
            SoundVolume = nil,
            KillSound = nil,
            BodySize = nil,
            ChangeChar = nil
        }
        local t_132 = { Type = "Toggler", Path = Gameplay.StretchRes, Command = nil }

        function t_132.Command(arg248) -- line: 6039
            -- upvalues:
            --  [1] v1030 (ref)
            --  [2] RunService_1 (copy)
            --  [3] CurrentCamera_1 (copy)

            _G.StretchRes = arg248

            if v1030 then
                v1030:Disconnect()
                v1030 = nil
            end

            if arg248 then
                v1030 = RunService_1.RenderStepped:Connect(function() -- line: 6046
                    -- upvalues:
                    --  [1] CurrentCamera_1 (ref)

                    CurrentCamera_1.CFrame = CurrentCamera_1.CFrame * CFrame.new(
                        0,
                        0,
                        0,
                        1,
                        0,
                        0,
                        0,
                        0.51,
                        0,
                        0,
                        0,
                        1
                    )
                end)

                return
            end

            local Position_12 = CurrentCamera_1.CFrame.Position
            CurrentCamera_1.CFrame = CFrame.new(
                Position_12,
                Position_12 + CurrentCamera_1.CFrame.LookVector
            )
        end

        t_124.StretchRes = t_132
        t_124.AutoReload = {
            Type = "Toggler",
            Path = Gameplay.AutoReload,
            Command = function(arg249) --[[ Command ]] -- line: 6058
                _G.AutoReload = arg249
            end
        }
        t_124.Headless = {
            Type = "Toggler",
            Path = Gameplay.Headless,
            Command = function(arg250) --[[ Command ]] -- line: 6065
                _G.Headless_SKIN = arg250
            end
        }
        t_124.Korblox = {
            Type = "Toggler",
            Path = Gameplay.Korblox,
            Command = function(arg251) --[[ Command ]] -- line: 6072
                _G.Korblox_SKIN = arg251
            end
        }
        t_124.Tracers = {
            Type = "Toggler",
            Path = Gameplay.Tracers,
            Command = function(arg252) --[[ Command ]] -- line: 6079
                _G.Tracers = arg252
            end
        }
        t_124.StreakTags = {
            Type = "Toggler",
            Path = Gameplay.StreakTags,
            Command = function(arg253) --[[ Command ]] -- line: 6086
                _G.STREAKTAGS_ENABLED = arg253
            end
        }
        t_124.ShowOwnUsername = {
            Type = "Toggler",
            Path = Gameplay.ShowOwnUsername,
            Command = function(arg254) --[[ Command ]] -- line: 6093
                -- upvalues:
                --  [1] LocalPlayer_2 (copy)

                LocalPlayer_2:SetAttribute("ShowOwnUsername", arg254)
                LocalPlayer_2:SetAttribute("ShowOwnNameTag", arg254)
            end
        }
        t_124.HidePlayerEmojis = {
            Type = "Toggler",
            Path = Gameplay.HidePlayerEmojis,
            Command = function(arg255) --[[ Command ]] -- line: 6102
                -- upvalues:
                --  [1] LocalPlayer_2 (copy)

                LocalPlayer_2:SetAttribute("HidePlayerEmojis", arg255)
                LocalPlayer_2:SetAttribute("HidePlayerNametags", arg255)
            end
        }
        t_124.Seats = {
            Type = "Toggler",
            Path = Gameplay.Seats,
            Command = function(arg256) --[[ Command ]] -- line: 6110
                for _, descendant_10 in workspace:GetDescendants() do
                    if descendant_10:IsA("Seat") then
                        descendant_10.Disabled = not arg256
                    end
                end
            end
        }
        t_124.AntiMacroFling = {
            Type = "Toggler",
            Path = Gameplay.AntiMacroFling,
            Command = function(arg257) --[[ Command ]] -- line: 6121
                -- upvalues:
                --  [1] v5 (copy)

                local Humanoid_20 = v5:FindFirstChildOfClass("Humanoid")

                if Humanoid_20 then
                    Humanoid_20:SetStateEnabled(Enum.HumanoidStateType.FallingDown, not arg257)
                end
            end
        }
        t_124.FOV = {
            Type = "Slider",
            Path = Gameplay.FOV,
            Command = function(arg258) --[[ Command ]] -- line: 6131
                -- upvalues:
                --  [1] CurrentCamera_1 (copy)
                --  [2] LocalPlayer_2 (copy)

                CurrentCamera_1.FieldOfView = arg258
                LocalPlayer_2:WaitForChild("DataFolder").Information.SFV.Value = arg258
            end,
            StartSlide = 70,
            EndSlide = 120,
            Increment = 1
        }
        t_124.Delay = { Type = "Textbox", Path = Gameplay.Delay }
        t_124.KeyBindsEditor = {
            Type = "Button",
            Path = Gameplay.Keybind,
            Command = function() --[[ Command ]] -- line: 6146
                -- upvalues:
                --  [1] Settings (copy)
                --  [2] MainScreenGui (copy)

                Settings.Visible = false
                MainScreenGui.KeybindEditor.Visible = true
            end
        }
        t_124.ColorCorrection = {
            Type = "Toggler",
            Path = Environment.ColorCorrection,
            Command = function(arg259) --[[ Command ]] -- line: 6154
                -- upvalues:
                --  [1] ColorCorrection (copy)

                _G.ColorCorrection = arg259
                ColorCorrection.Saturation = if not arg259 then 0.35 else 1.5
            end
        }
        t_124.Shadows = {
            Type = "Toggler",
            Path = Environment.Shadows,
            Command = function(arg260) --[[ Command ]] -- line: 6162
                -- upvalues:
                --  [1] Lighting (copy)

                Lighting.GlobalShadows = arg260
            end
        }
        t_132 = { Type = "Toggler", Path = Environment.MultiShader, Command = nil }

        function t_132.Command(arg261) -- line: 6169
            -- upvalues:
            --  [1] v1031 (ref)
            --  [2] applyMultiShader (copy)

            v1031 = arg261
            applyMultiShader()
        end

        t_124.MultiShader = t_132
        t_132 = { Type = "Toggler", Path = Environment.LowGFX, Command = nil }

        function t_132.Command(arg262) -- line: 6177
            -- upvalues:
            --  [1] v1029 (ref)
            --  [2] applyMultiShader (copy)

            if v1029 or _G.Reduce_LagParts == nil then
                return
            end

            repeat
                task.wait()
            until _G.Reduce_LagParts_Ready

            v1029 = true
            _G.Reduce_Lag = arg262
            applyMultiShader()
            local v1066 = 0

            for _, val_85 in pairs(_G.Reduce_LagParts) do
                task.spawn(function() -- line: 6190
                    -- upvalues:
                    --  [1] arg262 (copy)
                    --  [2] val_85 (copy)

                    if arg262 then
                        val_85[1].Material = Enum.Material.SmoothPlastic

                        return
                    end

                    val_85[1].Material = val_85[2]
                end)
                v1066 += 1

                if v1066 % 500 == 0 then
                    task.wait()
                end
            end

            for _, child_20 in pairs(workspace.MAP.Lights:GetChildren()) do
                if child_20.Name == "Light Post" then
                    v1066 = child_20:FindFirstChild("LightPart"):FindFirstChild("Beam")

                    if v1066 then
                        v1066.Enabled = not arg262
                    end
                end
            end

            v1029 = false
        end

        t_124.LowGFX = t_132
        t_124.DayNight = {
            Type = "Slider",
            Path = Environment.DayNight,
            Command = function(arg263) --[[ Command ]] -- line: 6216
                -- upvalues:
                --  [1] Lighting (copy)

                Lighting.ClockTime = arg263
            end,
            StartSlide = 0,
            EndSlide = 24,
            Increment = 1
        }
        t_124.KillSounds = {
            Type = "Toggler",
            Path = Sounds.KillSounds,
            Command = function(arg264) --[[ Command ]] -- line: 6226
                _G.KillSoundEnabled = arg264
            end
        }
        t_124.SoundVolume = {
            Type = "Slider",
            Path = Sounds.SoundVolume,
            StartSlide = 0,
            EndSlide = 1,
            Increment = 0.1
        }
        t_124.KillSound = { Type = "Textbox", Path = Passes.KillSound }
        t_124.BodySize = { Type = "Button", Path = Passes.BodySize }
        t_124.ChangeChar = { Type = "Textbox", Path = Passes.ChangeChar }
        task.spawn(function() -- line: 6251
            -- upvalues:
            --  [1] CurrentCamera_1 (copy)
            --  [2] LocalPlayer_2 (copy)

            CurrentCamera_1.FieldOfView = LocalPlayer_2:WaitForChild("DataFolder").Information.FOV.Value
        end)

        local function formatValue(arg265) -- line: 6255
            return (tostring(math.round(arg265 * 100) / 100))
        end

        local function paintToggle(arg266, arg267, arg268) -- line: 6259
            -- upvalues:
            --  [1] t_115 (copy)
            --  [2] TweenService (copy)
            --  [3] tweenInfo_56 (copy)

            local Main_2 = arg266.Toggler.Main
            local Switch = Main_2.Switch
            local UIStroke_8 = Main_2.UIStroke
            local v1069 = t_115[arg267]

            if arg268 then
                TweenService:Create(Main_2, tweenInfo_56, { BackgroundColor3 = v1069.Track }):Play()
                TweenService:Create(UIStroke_8, tweenInfo_56, { Color = v1069.Stroke }):Play()
                TweenService:Create(
                    Switch,
                    tweenInfo_56,
                    { BackgroundColor3 = v1069.Knob, Position = v1069.Position }
                ):Play()

                return
            end

            Main_2.BackgroundColor3 = v1069.Track
            UIStroke_8.Color = v1069.Stroke
            Switch.BackgroundColor3 = v1069.Knob
            Switch.Position = v1069.Position
        end

        _ = function() --[[ canChangeBodySize ]] -- line: 6276
            -- upvalues:
            --  [1] MarketplaceService_1 (copy)
            --  [2] LocalPlayer_2 (copy)

            local v1070, Result_23 = pcall(
                MarketplaceService_1.UserOwnsGamePassAsync,
                MarketplaceService_1,
                LocalPlayer_2.UserId,
                1480071153
            )

            if v1070 and Result_23 then
                return true
            end

            local GiftsFolder = LocalPlayer_2.DataFolder:FindFirstChild("GiftsFolder")
            v1070 = GiftsFolder

            if v1070 then
                v1070 = GiftsFolder:FindFirstChild("BodySize")
            end

            return if v1070 == nil then false else v1070.Value == true
        end

        _ = function() --[[ isAlive ]] -- line: 6286
            -- upvalues:
            --  [1] LocalPlayer_2 (copy)

            local v1072 = LocalPlayer_2.Character
            local v1073 = v1072

            if v1073 then
                v1073 = v1072:FindFirstChild("BodyEffects")
            end

            v1072 = v1073

            if v1072 then
                v1072 = v1073:FindFirstChild("K.O")
            end

            return if v1072 == nil then false else v1072.Value == false
        end

        local function selectTab(arg269, arg270) -- line: 6293
            -- upvalues:
            --  [1] AllButtons (copy)
            --  [2] color_6 (copy)
            --  [3] color_7 (copy)
            --  [4] TweenService (copy)
            --  [5] tweenInfo_57 (copy)
            --  [6] ScrollingFrame_2 (copy)

            local v1075

            for _, child_21 in AllButtons:GetChildren() do
                if
                    child_21:IsA("Frame")
                    and child_21:FindFirstChild("Underline")
                    and child_21:FindFirstChild("TextLabel")
                then
                    v1075 = if child_21.Name ~= arg269 then false else true
                    local v1076 = if not v1075 then 1 else 0
                    local v1077 = v1075 and color_6 or color_7

                    if arg270 then
                        TweenService:Create(
                            child_21.Underline,
                            tweenInfo_57,
                            { BackgroundTransparency = v1076 }
                        ):Play()
                        TweenService:Create(
                            child_21.TextLabel,
                            tweenInfo_57,
                            { TextColor3 = v1077 }
                        ):Play()
                    else
                        child_21.Underline.BackgroundTransparency = v1076
                        child_21.TextLabel.TextColor3 = v1077
                    end
                end
            end

            for _, child_22 in ScrollingFrame_2:GetChildren() do
                if child_22:IsA("Frame") then
                    v1075 = child_22.Name == arg269
                    child_22.Visible = v1075
                end
            end

            ScrollingFrame_2.CanvasPosition = Vector2.zero
        end

        for key_118, val_86 in t_124 do
            val_86.Key = key_118
            local Path = val_86.Path

            if val_86.Type == "Textbox" then
                local TextBox = Path.bg.TextBox
                TextBox.FocusLost:Connect(function(arg271) -- line: 6322
                    -- upvalues:
                    --  [1] TextBox (copy)
                    --  [2] key_118 (copy)
                    --  [3] MainEvent_3 (copy)
                    --  [4] LocalPlayer_2 (copy)

                    if not arg271 then
                        return
                    end

                    local Text_6 = TextBox.Text

                    if key_118 == "ChangeChar" then
                        if Text_6:gsub("%s", "") ~= "" then
                            MainEvent_3:FireServer("ChangeChar", Text_6)

                            return
                        end
                    elseif tonumber(Text_6) then
                        if key_118 == "Delay" then
                            local clampedValue_2 = math.clamp(tonumber(Text_6), 0, 200)
                            LocalPlayer_2.DataFolder.Information.GunDelay.Value = clampedValue_2
                            MainEvent_3:FireServer("ShootDelay", clampedValue_2)

                            return
                        end

                        if key_118 == "KillSound" then
                            MainEvent_3:FireServer("KillSoundChange", Text_6)

                            return
                        end
                    else
                        TextBox.Text = "Enter a Valid number"
                    end
                end)
            elseif val_86.Type == "Toggler" then
                local TextBox = Path.Toggler.Main.Switch
                local Hit = Path.Toggler:FindFirstChild("Hit")

                local function toggle() -- line: 6346
                    -- upvalues:
                    --  [1] key_118 (copy)
                    --  [2] v1029 (ref)
                    --  [3] TextBox (copy)
                    --  [4] paintToggle (copy)
                    --  [5] Path (copy)
                    --  [6] val_86 (copy)
                    --  [7] MainEvent_3 (copy)

                    if key_118 == "LowGFX" and v1029 then
                        return
                    end

                    local v1079 = not TextBox:GetAttribute("enabled")
                    TextBox:SetAttribute("enabled", v1079)
                    paintToggle(Path, v1079, true)

                    if val_86.Command then
                        if key_118 == "LowGFX" then
                            task.spawn(val_86.Command, v1079)
                        else
                            val_86.Command(v1079)
                        end
                    end

                    MainEvent_3:FireServer("SettingsChange", key_118, v1079)
                end

                TextBox.Activated:Connect(toggle)

                if Hit then
                    Hit.Activated:Connect(toggle)
                end
            elseif val_86.Type == "Slider" then
                local t_160 = { SliderData = nil, MoveInfo = nil }
                local t_161 = {
                    Start = val_86.StartSlide,
                    End = val_86.EndSlide,
                    Increment = val_86.Increment
                }
                t_160.SliderData = t_161
                local EasingStyle_Cubic = Enum.EasingStyle.Cubic
                local New_38 = Slider_m.new
                local v1082 = Path.Slider.Main
                t_160.MoveInfo = TweenInfo.new(0.1, EasingStyle_Cubic)
                local TextBox = New_38(v1082, t_160)
                val_86.slider = TextBox
                Path.Val.Text = formatValue(val_86.StartSlide)
                TextBox:Track()
                TextBox.Changed:Connect(function(arg272) -- line: 6374
                    -- upvalues:
                    --  [1] Path (copy)
                    --  [2] val_86 (copy)

                    Path.Val.Text = tostring(math.round(arg272 * 100) / 100)

                    if val_86.Command then
                        val_86.Command(arg272)
                    end
                end)
                TextBox.Released:Connect(function(arg273) -- line: 6380
                    -- upvalues:
                    --  [1] key_118 (copy)
                    --  [2] MainEvent_3 (copy)
                    --  [3] v1051 (ref)

                    if key_118 == "FOV" then
                        MainEvent_3:FireServer("UpdateFOV", arg273)
                    elseif key_118 == "SoundVolume" then
                        v1051 = arg273
                    end

                    MainEvent_3:FireServer("SettingsChange", key_118, arg273)
                end)
            elseif val_86.Type == "Button" then
                Path.bg.ImageButton.Activated:Connect(function() -- line: 6389
                    -- upvalues:
                    --  [1] val_86 (copy)
                    --  [2] key_118 (copy)
                    --  [3] MarketplaceService_1 (copy)
                    --  [4] LocalPlayer_2 (copy)
                    --  [5] Path (copy)
                    --  [6] t_178 (copy)
                    --  [7] MainEvent_3 (copy)

                    if val_86.Command then
                        val_86.Command()
                    end

                    if key_118 == "BodySize" then
                        local v1083, Result_24 = pcall(
                            MarketplaceService_1.UserOwnsGamePassAsync,
                            MarketplaceService_1,
                            LocalPlayer_2.UserId,
                            1480071153
                        )
                        local v1084, v1085

                        if v1083 and Result_24 then
                            v1084 = true
                        else
                            v1085 = LocalPlayer_2.DataFolder:FindFirstChild("GiftsFolder")
                            v1083 = v1085

                            if v1083 then
                                v1083 = v1085:FindFirstChild("BodySize")
                            end

                            v1084 = if v1083 == nil then false else v1083.Value == true
                        end

                        if v1084 then
                            v1083 = LocalPlayer_2.Character
                            v1085 = v1083

                            if v1085 then
                                v1085 = v1083:FindFirstChild("BodyEffects")
                            end

                            v1083 = v1085

                            if v1083 then
                                v1083 = v1085:FindFirstChild("K.O")
                            end

                            v1084 = if v1083 == nil then false else v1083.Value == false

                            if v1084 then
                                v1084 = Path.bg.TextLabel
                                v1084.Text = t_178[v1084.Text] or "Normal"
                                MainEvent_3:FireServer("SettingsChange", key_118, v1084.Text)
                                MainEvent_3:FireServer("BodySizeChange", v1084.Text)
                            end
                        end
                    end
                end)
            end
        end

        for key_119, val_87 in t_124 do
            local Slider_m = v1050[key_119]

            if val_87.Type == "Toggler" then
                local v1086 = Slider_m == true
                val_87.Path.Toggler.Main.Switch:SetAttribute("enabled", v1086)
                paintToggle(val_87.Path, v1086, false)

                if Slider_m ~= nil and val_87.Command then
                    if key_119 == "LowGFX" then
                        task.spawn(val_87.Command, v1086)
                    else
                        val_87.Command(v1086)
                    end
                end
            elseif val_87.Type == "Slider" then
                if tonumber(Slider_m) then
                    val_87.slider:OverrideValue((tonumber(Slider_m)))
                end
            elseif key_119 == "BodySize" and type(Slider_m) == "string" and t_178[Slider_m] then
                val_87.Path.bg.TextLabel.Text = Slider_m
                task.spawn(function() -- line: 6422
                    -- upvalues:
                    --  [1] MarketplaceService_1 (copy)
                    --  [2] LocalPlayer_2 (copy)
                    --  [3] MainEvent_3 (copy)
                    --  [4] Slider_m (copy)

                    local v1087, Result_25 = pcall(
                        MarketplaceService_1.UserOwnsGamePassAsync,
                        MarketplaceService_1,
                        LocalPlayer_2.UserId,
                        1480071153
                    )
                    local v1088, v1089

                    if v1087 and Result_25 then
                        v1088 = true
                    else
                        v1089 = LocalPlayer_2.DataFolder:FindFirstChild("GiftsFolder")
                        v1087 = v1089

                        if v1087 then
                            v1087 = v1089:FindFirstChild("BodySize")
                        end

                        v1088 = if v1087 == nil then false else v1087.Value == true
                    end

                    if v1088 then
                        v1087 = LocalPlayer_2.Character
                        v1089 = v1087

                        if v1089 then
                            v1089 = v1087:FindFirstChild("BodyEffects")
                        end

                        v1087 = v1089

                        if v1087 then
                            v1087 = v1089:FindFirstChild("K.O")
                        end

                        v1088 = if v1087 == nil then false else v1087.Value == false

                        if v1088 then
                            MainEvent_3:FireServer("BodySizeChange", Slider_m)
                        end
                    end
                end)
            end
        end

        for _, child_23 in AllButtons:GetChildren() do
            if child_23:IsA("Frame") and child_23:FindFirstChild("ImageButton") then
                child_23.ImageButton.Activated:Connect(function() -- line: 6432
                    -- upvalues:
                    --  [1] selectTab (copy)
                    --  [2] child_23 (copy)

                    selectTab(child_23.Name, true)
                end)
            end
        end

        local SkySetsVers1 = LocalPlayer_2:WaitForChild("PlayerGui"):WaitForChild(
            "Sky Sets vers 1",
            10
        )

        if SkySetsVers1 then
            local SkyHeader = Environment:WaitForChild("SkyHeader")
            local SkyList = Environment:WaitForChild("SkyList")
            local Template_2 = SkyList:WaitForChild("Template")
            local color_8 = Color3.fromRGB(61, 220, 132)
            local color_9 = Color3.fromRGB(40, 40, 40)
            local t_162 = {
                Background = Color3.fromRGB(22, 40, 29),
                Stroke = Color3.fromRGB(74, 107, 85),
                Text = color_8
            }
            local t_163 = {
                Background = Color3.fromRGB(30, 30, 30),
                Stroke = Color3.fromRGB(55, 55, 55),
                Text = Color3.fromRGB(150, 150, 150)
            }
            local t_164 = {
                "SkyboxBk",
                "SkyboxDn",
                "SkyboxFt",
                "SkyboxLf",
                "SkyboxRt",
                "SkyboxUp",
                "SunTextureId",
                "MoonTextureId",
                "StarCount",
                "CelestialBodiesShown",
                "SunAngularSize",
                "MoonAngularSize"
            }
            local t_165 = {
                Atmosphere = { "Density", "Offset", "Color", "Decay", "Glare", "Haze" },
                BloomEffect = { "Enabled", "Intensity", "Size", "Threshold" },
                BlurEffect = { "Enabled", "Size" },
                SunRaysEffect = { "Enabled", "Intensity", "Spread" },
                DepthOfFieldEffect = {
                    "Enabled",
                    "FarIntensity",
                    "FocusDistance",
                    "InFocusRadius",
                    "NearIntensity"
                }
            }
            local t_171 = {}
            local t_172 = {}
            local t_173 = {}
            local v1101 = "Default"

            local function snapshot(arg274, arg275) -- line: 6475
                local t_174 = {}

                for _, val_88 in ipairs(arg275) do
                    local Success_23, Result_26 = pcall(function() -- line: 6478
                        -- upvalues:
                        --  [1] arg274 (copy)
                        --  [2] val_88 (copy)

                        return arg274[val_88]
                    end)

                    if Success_23 then
                        t_174[val_88] = Result_26
                    end
                end

                return t_174
            end

            local function applyValues(arg276, arg277) -- line: 6488
                for key_122, val_89 in pairs(arg277) do
                    pcall(function() -- line: 6490
                        -- upvalues:
                        --  [1] arg276 (copy)
                        --  [2] key_122 (copy)
                        --  [3] val_89 (copy)

                        arg276[key_122] = val_89
                    end)
                end
            end

            local v1103 = snapshot((function() --[[ getLightingSky ]] -- line: 6496
                -- upvalues:
                --  [1] Lighting (copy)

                local Sky = Lighting:FindFirstChildOfClass("Sky")

                if not Sky then
                    Sky = Instance.new("Sky")
                    Sky.Parent = Lighting
                end

                return Sky
            end)(), t_164)

            local _ = function(arg278) --[[ effectKey ]] -- line: 6507
                if arg278:IsA("BlurEffect") then
                    return arg278.ClassName .. ":" .. arg278.Name
                end

                return arg278.ClassName
            end

            local _ = function(arg279) --[[ findEffectTarget ]] -- line: 6514
                -- upvalues:
                --  [1] Lighting (copy)

                if arg279:IsA("BlurEffect") then
                    local v1104 = Lighting:FindFirstChild(arg279.Name)

                    if v1104 and v1104:IsA("BlurEffect") then
                        return v1104
                    end

                    return nil
                end

                return Lighting:FindFirstChildOfClass(arg279.ClassName)
            end

            local function restoreEffects() -- line: 6525
                -- upvalues:
                --  [1] t_173 (ref)
                --  [2] Lighting (copy)
                --  [3] applyValues (copy)

                local v1106

                for _, val_90 in pairs(t_173) do
                    local Template_3 = val_90.Template

                    if Template_3:IsA("BlurEffect") then
                        local v1105 = Lighting:FindFirstChild(Template_3.Name)
                        v1106 = if v1105 and v1105:IsA("BlurEffect") then v1105 else nil
                    else
                        v1106 = Lighting:FindFirstChildOfClass(Template_3.ClassName)
                    end

                    if v1106 then
                        applyValues(v1106, val_90.Values)
                    end
                end

                t_173 = {}
            end

            local function applyEffects(arg280) -- line: 6535
                -- upvalues:
                --  [1] t_165 (copy)
                --  [2] Lighting (copy)
                --  [3] t_173 (ref)
                --  [4] snapshot (copy)
                --  [5] applyValues (copy)

                local v1110

                for _, child_24 in ipairs(arg280:GetChildren()) do
                    local v1108 = t_165[child_24.ClassName]

                    if v1108 then
                        if child_24:IsA("BlurEffect") then
                            local v1109 = Lighting:FindFirstChild(child_24.Name)
                            v1110 = if v1109 and v1109:IsA("BlurEffect") then v1109 else nil
                        else
                            v1110 = Lighting:FindFirstChildOfClass(child_24.ClassName)
                        end

                        if v1110 then
                            local v1111 = if child_24:IsA("BlurEffect") then child_24.ClassName .. ":" .. child_24.Name else child_24.ClassName

                            if not t_173[v1111] then
                                local t_175 = {
                                    Template = child_24,
                                    Values = snapshot(v1110, v1108)
                                }
                                t_173[v1111] = t_175
                            end

                            applyValues(v1110, (snapshot(child_24, v1108)))
                        end
                    end
                end
            end

            local _ = function(arg281, arg282) --[[ setCardState ]] -- line: 6551
                -- upvalues:
                --  [1] t_172 (copy)
                --  [2] t_163 (copy)
                --  [3] t_162 (copy)
                --  [4] color_8 (copy)
                --  [5] color_9 (copy)

                local v1114 = t_172[arg281]
                local v1115 = arg282 and t_163 or t_162
                v1114.ApplyButton.Text = if not arg282 then "Apply" else "Applied"
                v1114.ApplyButton.BackgroundColor3 = v1115.Background
                v1114.ApplyButton.TextColor3 = v1115.Text
                v1114.ApplyButton.UIStroke.Color = v1115.Stroke
                local UIStroke_9 = v1114.UIStroke
                UIStroke_9.Color = arg282 and color_8 or color_9
            end

            local function applySky(arg283, arg284) -- line: 6561
                -- upvalues:
                --  [1] t_171 (copy)
                --  [2] v1101 (ref)
                --  [3] restoreEffects (copy)
                --  [4] Lighting (copy)
                --  [5] applyValues (copy)
                --  [6] snapshot (copy)
                --  [7] t_164 (copy)
                --  [8] applyEffects (copy)
                --  [9] v1103 (copy)
                --  [10] t_172 (copy)
                --  [11] t_163 (copy)
                --  [12] t_162 (copy)
                --  [13] color_8 (copy)
                --  [14] color_9 (copy)
                --  [15] MainEvent_3 (copy)

                local v1118 = t_171[arg283]

                if not v1118 then
                    arg283 = "Default"
                end

                if arg283 == v1101 then
                    return
                end

                restoreEffects()
                local v1119 = Lighting:FindFirstChildOfClass("Sky")

                if not v1119 then
                    v1119 = Instance.new("Sky")
                    v1119.Parent = Lighting
                end

                if v1118 then
                    applyValues(v1119, (snapshot(v1118.sky, t_164)))

                    if v1118.model:GetAttribute("ApplyEffects") then
                        applyEffects(v1118.model)
                    end
                else
                    applyValues(v1119, v1103)
                end

                v1101 = arg283

                for key_125, _ in pairs(t_172) do
                    local v1121 = if key_125 ~= arg283 then false else true
                    v1119 = t_172[key_125]
                    v1118 = v1121 and t_163 or t_162
                    local v1122 = if not v1121 then "Apply" else "Applied"
                    v1119.ApplyButton.Text = v1122
                    v1119.ApplyButton.BackgroundColor3 = v1118.Background
                    v1119.ApplyButton.TextColor3 = v1118.Text
                    v1119.ApplyButton.UIStroke.Color = v1118.Stroke
                    local UIStroke_10 = v1119.UIStroke
                    local v1123 = v1121 and color_8 or color_9
                    UIStroke_10.Color = v1123
                end

                if arg284 then
                    MainEvent_3:FireServer("SettingsChange", "Sky", arg283)
                end
            end

            local v1124 = 0

            for _, val_92 in ipairs(SkySetsVers1:GetChildren()) do
                local Sky_1 = val_92:FindFirstChildOfClass("Sky")

                if val_92:IsA("Model") and Sky_1 then
                    v1124 += 1
                    local v1126 = val_92.Name:match("^%s*(.-)%s*$")
                    t_171[v1126] = { model = val_92, sky = Sky_1 }
                    local v1127 = Template_2:Clone()
                    v1127.Name = v1126
                    v1127.LayoutOrder = v1124
                    v1127.NameLabel.Text = v1126
                    v1127.Preview.Image = Sky_1.SkyboxFt
                    v1127.Visible = true
                    v1127.Parent = SkyList
                    t_172[v1126] = v1127
                    v1127.ApplyButton.Activated:Connect(function() -- line: 6608
                        -- upvalues:
                        --  [1] applySky (copy)
                        --  [2] v1126 (copy)

                        applySky(v1126, true)
                    end)
                end
            end

            SkyHeader.ResetButton.Activated:Connect(function() -- line: 6614
                -- upvalues:
                --  [1] applySky (copy)

                applySky("Default", true)
            end)
            v1124 = v1050.Sky

            if type(v1124) == "string" and t_171[v1124] then
                applySky(v1124, false)
            end
        end

        selectTab("Gameplay", false)

        local _ = function(arg285) --[[ setsound ]] -- line: 6628
            -- upvalues:
            --  [1] v1051 (ref)

            arg285.Volume = v1051
        end

        game.Workspace.Players.DescendantAdded:Connect(function(descendant_12: Instance) -- line: 6634
            -- upvalues:
            --  [1] v1051 (ref)

            if descendant_12:IsA("Sound") and descendant_12.Parent.Name == "Handle" then
                descendant_12.Volume = v1051
            end
        end)
        game.Workspace.Ignored.DescendantAdded:Connect(function(descendant_13: Instance) -- line: 6640
            -- upvalues:
            --  [1] v1051 (ref)

            if descendant_13:IsA("Sound") and descendant_13.Name == "bloodSound" then
                descendant_13.Volume = v1051
            end
        end)

        for _, child_25 in pairs(workspace.Ignored.Shop:GetChildren()) do
            if child_25:FindFirstChild("Highlight") then
                child_25.Highlight:Destroy()
            end

            if child_25:FindFirstChild("ClickDetector") then
                local ClickDetector = child_25.ClickDetector
                ClickDetector.MouseHoverEnter:Connect(function() -- line: 6652
                    -- upvalues:
                    --  [1] child_25 (copy)

                    local Highlight_1 = Instance.new("Highlight", child_25)
                    Highlight_1.DepthMode = Enum.HighlightDepthMode.Occluded
                    Highlight_1.FillTransparency = 0.5
                    Highlight_1.OutlineTransparency = 0
                    Highlight_1.OutlineColor = Color3.fromRGB(255, 255, 255)
                    Highlight_1.FillColor = Color3.fromRGB(255, 255, 255)
                end)
                ClickDetector.MouseHoverLeave:Connect(function() -- line: 6660
                    -- upvalues:
                    --  [1] child_25 (copy)

                    if child_25:FindFirstChild("Highlight") then
                        child_25.Highlight:Destroy()
                    end
                end)
            end
        end
    end
end

repeat
    wait()
until _G.Reduce_Lag ~= nil
