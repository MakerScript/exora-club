-- Script Path: game:GetService("Workspace")["d52fcae7-0e35-421f-b366-41be86274106"].bearcomradio2.Scripts.Input.AimingInput
-- Took 0.03s to decompile.
-- Executor: Madium (2.0.0)

-- сделаю вид типо я не знаю что никнейм моего альта тут
local t = {}
t.__index = t
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")

function t.Init(arg1) -- line: 12
    -- upvalues:
    --  [1] t (copy)
    --  [2] Players (copy)
    --  [3] ReplicatedStorage (copy)

    local t_1 = setmetatable({}, t)
    t_1.InputController, t_1.AlreadySet, t_1.IsAiming, _G.MobileShiftLock = arg1, false, false, false
    t_1.Player, t_1.Character = Players.LocalPlayer, Players.LocalPlayer.Character
    t_1.Menu = t_1.Player.PlayerGui:WaitForChild("Menu")
    local Animator = t_1.Character.Humanoid.Animator
    local Animations = ReplicatedStorage.Storage.Animations
    t_1.SmallGunAim = Animator:LoadAnimation(Animations.Aim)
    t_1.SmallGunShots = {
        Animator:LoadAnimation(Animations.Shot),
        Animator:LoadAnimation(Animations.Shot)
    }
    t_1.SmallGunAimShots = {
        Animator:LoadAnimation(Animations.AimShot),
        Animator:LoadAnimation(Animations.AimShot)
    }
    local DataFolder = t_1.Player:WaitForChild("DataFolder", 30)
    local BodyEffects = t_1.Character:WaitForChild("BodyEffects", 30)
    t_1.DataFolder = DataFolder
    t_1.BodyEffects = BodyEffects
    local InfoModule_m = require(ReplicatedStorage.Storage.Modules.InfoModule)
    local v1 = require(ReplicatedStorage.Storage.Modules.InfoModule).IsMobile()
    t_1.MainModule = InfoModule_m
    t_1.IsMobile = v1
    t_1.AimTweens = {}
    t_1.LastAimStatus = nil
    t_1.ShotToken = 0
    t_1.ShotAnimationIndex = 0
    t_1:Setup()
    debug.setmemorycategory("DAT/AimingInput")

    return t_1
end

function t.CheckCursor(arg2) -- line: 48
    return (tonumber(arg2.DataFolder.CursorImage.Value))
end

function t.Tween(arg3, arg4, arg5, arg6) -- line: 52
    -- upvalues:
    --  [1] TweenService (copy)

    local v2 = arg3.AimTweens[arg4]

    if v2 then
        v2:Cancel()
    end

    local v3 = TweenService:Create(arg4, arg5, arg6)
    arg3.AimTweens[arg4] = v3
    v3.Completed:Once(function() -- line: 62
        -- upvalues:
        --  [1] arg3 (copy)
        --  [2] arg4 (copy)
        --  [3] v3 (copy)

        if arg3.AimTweens[arg4] == v3 then
            arg3.AimTweens[arg4] = nil
        end
    end)
    v3:Play()

    return v3
end

function t.TweenReticle(
    arg7,
    arg8,
    arg9,
    arg10,
    arg11,
    arg12
) -- line: 73
    local Aim = arg7.Menu.Main.Aim
    local v4 = if not arg8 then 15 else 9
    local v5 = if not arg8 then 28 else 20
    local v6

    if arg9 then
        v6 = if not arg8 then 4 else 3
        v4 += v6
        v6 = if not arg8 then 3 else 2
        v5 += v6
    end

    v6 = TweenInfo.new
    v6 = v6(arg10, arg11 or Enum.EasingStyle.Sine, arg12 or Enum.EasingDirection.Out)
    local t_4 = { Size = UDim2.new(0, v5, 0, v5) }
    arg7:Tween(Aim.CursorImage, v6, t_4)
    local t_5 = { Position = UDim2.new(0.5, 0, 0.5, -v4) }
    arg7:Tween(Aim.Top, v6, t_5)
    local t_6 = { Position = UDim2.new(0.5, 0, 0.5, v4) }
    arg7:Tween(Aim.Bottom, v6, t_6)
    local t_7 = { Position = UDim2.new(0.5, v4, 0.5, 0) }
    arg7:Tween(Aim.Right, v6, t_7)
    local t_8 = { Position = UDim2.new(0.5, -v4, 0.5, 0) }
    arg7:Tween(Aim.Left, v6, t_8)
end

function t.ReloadCursor(arg13, arg14) -- line: 96
    local Aim_1 = arg13.Menu.Main.Aim
    local v9 = if not arg14 then 0 else 0.5
    local tweenInfo = TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
    arg13:Tween(Aim_1.CursorImage, tweenInfo, { ImageTransparency = v9 })
    arg13:Tween(Aim_1.Top, tweenInfo, { BackgroundTransparency = v9 })
    arg13:Tween(Aim_1.Bottom, tweenInfo, { BackgroundTransparency = v9 })
    arg13:Tween(Aim_1.Right, tweenInfo, { BackgroundTransparency = v9 })
    arg13:Tween(Aim_1.Left, tweenInfo, { BackgroundTransparency = v9 })
end

function t.GunshotReticle(arg15) -- line: 108
    arg15.ShotToken += 1
    local IsAiming = arg15.IsAiming
    local ShotToken = arg15.ShotToken
    arg15:TweenReticle(
        IsAiming,
        true,
        0.11,
        Enum.EasingStyle.Sine,
        Enum.EasingDirection.Out
    )
    task.delay(0.11, function() -- line: 122
        -- upvalues:
        --  [1] arg15 (copy)
        --  [2] ShotToken (copy)
        --  [3] IsAiming (copy)

        if arg15.ShotToken ~= ShotToken then
            return
        end

        arg15:TweenReticle(
            IsAiming,
            false,
            0.26,
            Enum.EasingStyle.Quart,
            Enum.EasingDirection.Out
        )
    end)
end

function t.PlayShotAnimation(arg16, arg17) -- line: 137
    arg16.ShotAnimationIndex = arg16.ShotAnimationIndex % 2 + 1
    local v10 = arg17 and arg16.SmallGunAimShots or arg16.SmallGunShots
    local v11 = v10[arg16.ShotAnimationIndex]
    local v13 = v10[if arg16.ShotAnimationIndex == 1 then 2 else 1]

    if v13.IsPlaying then
        v13:Stop(0.12)
    end

    if v11.IsPlaying then
        v11:Stop(0.08)
    end

    v11:Play(0.14, if not arg17 then 0.9 else 0.82, 0.92)
end

function t.CameraRecoil(_) -- line: 155
    local CurrentCamera = workspace.CurrentCamera
    local v15 = if not (math.random() > 0.5) then -0.004 else 0.004

    if CurrentCamera then
        CurrentCamera.CFrame = CurrentCamera.CFrame * CFrame.Angles(0.004, v15, 0)
    end
end

function t.Aim(arg19, arg20, arg21) -- line: 164
    local Aim_2 = arg19.Menu.Main.Aim

    if arg19:CheckCursor() then
        Aim_2.BackgroundTransparency, Aim_2.CursorImage.Visible, Aim_2.Top.Visible, Aim_2.Bottom.Visible, Aim_2.Right.Visible, Aim_2.Left.Visible = 1, true, false, false, false, false
    else
        Aim_2.BackgroundTransparency, Aim_2.CursorImage.Visible, Aim_2.Top.Visible, Aim_2.Bottom.Visible, Aim_2.Right.Visible, Aim_2.Left.Visible = 0, false, true, true, true, true
    end

    Aim_2.Position = _G.MobileShiftLock and UDim2.new(0.5, 0, 0.5, -30) or UDim2.new(
        0,
        arg19.Player:GetMouse().X,
        0,
        arg19.Player:GetMouse().Y
    )

    if arg20 then
        _G.Aimed = true
        Aim_2.Visible = true
        arg19.Player:GetMouse().Icon = "rbxassetid://33410686"

        if arg19.LastAimStatus ~= true then
            arg19.LastAimStatus = true
            arg19.ShotToken += 1
            arg19:TweenReticle(
                true,
                false,
                0.16,
                Enum.EasingStyle.Quart,
                Enum.EasingDirection.Out
            )
            _G.UpdateAimed(true)

            if not arg19.SmallGunAim.IsPlaying then
                arg19.SmallGunAim:Play(0.16, 1, 1)

                return
            end
        end
    else
        _G.Aimed = false
        Aim_2.Visible = arg21 == true
        arg19.Player:GetMouse().Icon = if arg21 then "rbxassetid://33410686" else ""

        if arg19.LastAimStatus ~= false then
            arg19.LastAimStatus = false
            arg19.ShotToken += 1
            arg19:TweenReticle(
                false,
                false,
                0.2,
                Enum.EasingStyle.Quart,
                Enum.EasingDirection.Out
            )
            _G.UpdateAimed(false)

            if arg19.SmallGunAim.IsPlaying then
                arg19.SmallGunAim:Stop(0.18)
            end
        end
    end
end

function t.UpdateCooldownBar(arg22) -- line: 224
    local CooldownBar = arg22.CooldownBar

    if arg22:CheckCursor() then
        CooldownBar.Visible = false

        return
    end

    local Tool = arg22.Character:FindFirstChildOfClass("Tool")
    local v20 = Tool

    if v20 then
        v20 = Tool:GetAttribute("Cooldown")
    end

    if not Tool or typeof(v20) ~= "number" or v20 <= 0 then
        CooldownBar.Visible = false

        return
    end

    local now = tick()
    local ShotCooldownStarted = Tool:GetAttribute("ShotCooldownStarted")
    local v21 = typeof(ShotCooldownStarted) == "number" and math.max(
        0,
        ShotCooldownStarted + v20 - now
    ) or 0

    if not arg22.MainModule.CanFireWithWeaponLock(Tool.Name, arg22.BodyEffects.CanShoot.Value) then
        local WeaponSwitchCooldownStarted = arg22.BodyEffects:GetAttribute(
            "WeaponSwitchCooldownStarted"
        )
        local WeaponSwitchCooldownDuration = arg22.BodyEffects:GetAttribute(
            "WeaponSwitchCooldownDuration"
        )

        if
            typeof(WeaponSwitchCooldownStarted) == "number"
            and typeof(WeaponSwitchCooldownDuration) == "number"
            and WeaponSwitchCooldownDuration > 0
        then
            local maximum = math.max(
                0,
                WeaponSwitchCooldownStarted + WeaponSwitchCooldownDuration - now
            )

            if v21 < maximum then
                v21 = maximum
                v20 = WeaponSwitchCooldownDuration
            end
        end
    end

    CooldownBar.Visible = v21 > 0 and true

    if CooldownBar.Visible then
        local clampedValue = math.clamp(v21 / v20, 0, 1)

        if clampedValue >= 1 then
            arg22.CooldownGradient.Transparency = NumberSequence.new(0)

            return
        end

        if clampedValue <= 0 then
            arg22.CooldownGradient.Transparency = NumberSequence.new(1)

            return
        end

        local v23 = clampedValue + math.min(0.02, (1 - clampedValue) / 2)
        arg22.CooldownGradient.Transparency = NumberSequence.new(
            {
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(clampedValue, 0),
                NumberSequenceKeypoint.new(v23, 1),
                NumberSequenceKeypoint.new(1, 1)
            }
        )
    end
end

function t.Setup(arg23) -- line: 273
    -- upvalues:
    --  [1] RunService (copy)
    --  [2] ReplicatedStorage (copy)

    arg23.CooldownBar = arg23.Menu.Main.Aim:WaitForChild("Cooldown")
    arg23.CooldownGradient = arg23.CooldownBar:WaitForChild("UIGradient")
    arg23.CooldownGradient.Enabled = true
    arg23.CooldownGradient.Rotation = 0
    arg23.CooldownBar.Visible = false
    local RenderSteppedConnection = RunService.RenderStepped:Connect(function() -- line: 280
        -- upvalues:
        --  [1] arg23 (copy)

        arg23:UpdateCooldownBar()
    end)
    arg23.Character.Destroying:Once(function() -- line: 283
        -- upvalues:
        --  [1] RenderSteppedConnection (copy)

        RenderSteppedConnection:Disconnect()
    end)

    for _, val in next, { "MouseButton2", "ButtonL2" } do
        arg23.InputController:GetInput(val).Changed:Connect(function(arg24) -- line: 287
            -- upvalues:
            --  [1] arg23 (copy)

            arg23.IsAiming = arg24
        end)
    end

    RunService.Heartbeat:Connect(function() -- line: 292
        -- upvalues:
        --  [1] arg23 (copy)
        --  [2] ReplicatedStorage (ref)

        if arg23.MainModule.IsArmed(arg23.Character) then
            arg23.AlreadySet = false
            local v25 = _G.MobileShiftLock and workspace.CurrentCamera.CFrame.Position + workspace.CurrentCamera.CFrame.LookVector * 60 or arg23.Player:GetMouse().Hit.Position
            ReplicatedStorage.Storage.Remotes.Unreliable:FireServer("UpdateMousePos", v25)
            arg23:Aim(arg23.IsAiming, if not arg23.IsAiming then true else nil)

            return
        end

        if arg23.AlreadySet then
            return
        end

        arg23.AlreadySet = true
        arg23:Aim(false)
    end)

    if arg23.MainModule.IsMobile() then
        arg23.Menu.Bottom.BottomLeft.Frame.MouseLock.Visible = true
        _G.UpdateAimed(false)
    end

    arg23.Menu.Bottom.BottomLeft.Frame.MouseLock.Activated:Connect(function() -- line: 317
        -- upvalues:
        --  [1] arg23 (copy)

        _G.MobileShiftLock = not _G.MobileShiftLock

        if _G.MobileShiftLock then
            arg23.IsAiming = true
            arg23.Menu.Main.Aim.Visible = true
            arg23.Menu.Main.Aim.Position = UDim2.new(0.5, 0, 0.5, -30)
        else
            arg23.IsAiming = false
            arg23.Menu.Main.Aim.Visible = true
        end

        _G.UpdateAimed(_G.MobileShiftLock)
    end)
    arg23.BodyEffects.GunShotChanges:GetPropertyChangedSignal("Value"):Connect(function() -- line: 332
        -- upvalues:
        --  [1] arg23 (copy)

        local v29 = arg23.MainModule.IsArmed(arg23.Character)

        if not v29 or v29[1].Name == "[Flamethrower]" then
            return
        end

        local v30 = arg23.SmallGunAim.IsPlaying or arg23.Character:FindFirstChild(
            "[TacticalShotgun]"
        ) or arg23.Character:FindFirstChild("[Shotgun]") or arg23.Character:FindFirstChild("[AWP]")
        arg23:GunshotReticle()
        arg23:CameraRecoil()
        arg23:PlayShotAnimation(if v30 then true else false)
    end)
    arg23:ReloadCursor(arg23.BodyEffects.Reload.Value)
    arg23.BodyEffects.Reload:GetPropertyChangedSignal("Value"):Connect(function() -- line: 351
        -- upvalues:
        --  [1] arg23 (copy)

        arg23:ReloadCursor(arg23.BodyEffects.Reload.Value)
    end)
end

return t
