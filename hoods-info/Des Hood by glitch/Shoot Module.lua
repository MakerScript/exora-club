-- Script Path: game:GetService("ReplicatedStorage").Modules.GunHandler
-- Took 0.04s to decompile.
-- Executor: Madium (2.0.0)

local t = { "[TacticalShotgun]" }
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local CurrentCamera = workspace.CurrentCamera
local TweenService = game:GetService("TweenService")
game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local mouse = LocalPlayer:GetMouse()
local v1 = LocalPlayer.Character
local SkinAssets = ReplicatedStorage.SkinAssets

if not v1 then
    v1 = LocalPlayer.CharacterAdded:Wait()
end

local animationTrack = v1.Humanoid.Animator:LoadAnimation(
    ReplicatedStorage:WaitForChild("Animations"):WaitForChild("GunCombat"):WaitForChild("Shoot")
)
local animationTrack_1 = v1.Humanoid.Animator:LoadAnimation(
    ReplicatedStorage:WaitForChild("Animations"):WaitForChild("GunCombat"):WaitForChild("AimShoot")
)
local serverTimestamp = workspace:GetServerTimeNow()
local GunSoundPlay_m = require(ReplicatedStorage:WaitForChild("GunSoundPlay"))
local BulletColors_m = require(ReplicatedStorage:WaitForChild("BulletColors"))

local function InterpolateColor(arg1, arg2) -- line: 20
    if arg2 == 0 then
        return arg1.Keypoints[1].Value
    end

    if arg2 == 1 then
        return arg1.Keypoints[#arg1.Keypoints].Value
    end

    for index = 1, #arg1.Keypoints - 1 do
        local v4 = arg1.Keypoints[index]
        local v5 = arg1.Keypoints[index + 1]

        if arg2 >= v4.Time and arg2 < v5.Time then
            local v6 = (arg2 - v4.Time) / (v5.Time - v4.Time)

            return Color3.new(
                (v5.Value.R - v4.Value.R) * v6 + v4.Value.R,
                (v5.Value.G - v4.Value.G) * v6 + v4.Value.G,
                (v5.Value.B - v4.Value.B) * v6 + v4.Value.B
            )
        end
    end
end

local function PlayShootAnimation(arg3) -- line: 41
    -- upvalues:
    --  [1] v1 (ref)
    --  [2] LocalPlayer (copy)
    --  [3] animationTrack (ref)
    --  [4] animationTrack_1 (ref)
    --  [5] ReplicatedStorage (copy)
    --  [6] t (copy)

    if v1 ~= LocalPlayer.Character then
        v1 = LocalPlayer.Character

        if animationTrack then
            animationTrack:Stop()
        end

        if animationTrack_1 then
            animationTrack_1:Stop()
        end

        animationTrack = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(
            ReplicatedStorage.Animations.GunCombat.Shoot
        )
        animationTrack_1 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(
            ReplicatedStorage.Animations.GunCombat.AimShoot
        )
    end

    if _G.Aimed or table.find(t, arg3.Parent.Name) then
        animationTrack_1:Play()

        return
    end

    animationTrack:Play()
end

shared.PlayerShot = PlayShootAnimation
local t_1 = {
    GetCanShoot = require(script.CanShoot),
    GetAim = function(arg4) --[[ GetAim ]] -- line: 60
        -- upvalues:
        --  [1] CurrentCamera (copy)
        --  [2] mouse (copy)

        if _G.MobileShiftLock then
            return (CurrentCamera.CFrame.p + CurrentCamera.CFrame.LookVector * 60 - arg4).unit
        end

        local v7

        if mouse.Target then
            v7 = mouse.Hit.p
        else
            local v8 = CurrentCamera.CFrame
            local LookVector = v8.LookVector
            local P = v8.p
            local ray = CurrentCamera:ScreenPointToRay(mouse.X, mouse.Y)
            local Direction = ray.Direction
            local Origin = ray.Origin
            v7 = Origin + Direction * ((P + LookVector * 60 - Origin):Dot(LookVector) / Direction:Dot(
                LookVector
            ))
        end

        return (v7 - arg4).Unit, (v7 - arg4).Magnitude
    end
}
local t_2 = {}

function t_1.Shoot(arg5) -- line: 82
    -- upvalues:
    --  [1] ReplicatedStorage (copy)
    --  [2] SkinAssets (copy)
    --  [3] InterpolateColor (copy)
    --  [4] TweenService (copy)
    --  [5] BulletColors_m (copy)
    --  [6] LocalPlayer (copy)
    --  [7] serverTimestamp (copy)
    --  [8] PlayShootAnimation (copy)
    --  [9] t_2 (copy)
    --  [10] GunSoundPlay_m (copy)

    local Shooter = arg5.Shooter
    local Handle = arg5.Handle
    local AimPosition = arg5.AimPosition
    local BeamColor = arg5.BeamColor
    local v10 = Shooter and Shooter:GetAttribute("BulletColor") or nil

    if Shooter and Handle and Handle.Parent then
        local attribute = Shooter:GetAttribute("BulletColor_" .. Handle.Parent.Name)

        if attribute then
            v10 = attribute
        end
    end

    local IsReflecting = arg5.IsReflecting
    local v12 = tonumber(arg5.Range) or 200
    local minimum = math.min(v12, 200)
    local v12 = nil

    if Handle then
        v12 = Handle:GetAttribute("SkinName")
    end

    if typeof(AimPosition) ~= "Vector3" or not Handle or not Handle:IsDescendantOf(workspace) then
        return
    end

    local Magnitude = (AimPosition - Handle.Position).Magnitude

    if Magnitude <= 0 then
        return
    end

    local WorldPosition = Handle.Muzzle.WorldPosition
    local Unit = (AimPosition - WorldPosition).Unit
    local v13 = RaycastParams.new()
    local v14 = Shooter
    local v16 = ReplicatedStorage.MainModule
    local v15 = require(v16).Ignored
    v13.FilterDescendantsInstances = { v14, unpack(v15) }
    v14 = Enum.RaycastFilterType.Exclude
    v13.FilterType = v14
    v14 = true
    v13.IgnoreWater = v14
    v14 = nil
    local v17 = nil
    v15 = nil
    local v18 = WorldPosition
    v16 = workspace:Raycast(v18, Unit * minimum, v13)
    local v20 = v16
    local v21

    if v20 then
        v14 = v20.Instance
        v17 = v20.Position
        v15 = v20.Normal
    else
        v18 = Magnitude
        v21 = math.min(v18, minimum)
        v16 = Unit * v21
        v17 = WorldPosition + v16
        v14 = nil
        v15 = nil
    end

    v16 = Instance.new
    v21 = "Part"
    v16 = v16(v21)
    local v22 = v16
    v18 = "OwnerCharacter"
    v22:SetAttribute(v18, Shooter.Name)
    v16 = "BULLET_RAYS"
    v22.Name = v16
    v16 = true
    v22.Anchored = v16
    v16 = false
    v22.CanCollide = v16
    v16 = Vector3.new(0, 0, 0)
    v22.Size = v16
    v16 = 1
    v22.Transparency = v16
    v16 = game.Debris
    v18 = v22
    v16:AddItem(v18, 1)
    v16 = CFrame.new
    v21 = WorldPosition
    v18 = v17
    v16 = v16(v21, v18)
    v22.CFrame = v16
    v16 = Enum.Material.SmoothPlastic
    v22.Material = v16
    v16 = workspace.Ignored.Siren.Radius
    v22.Parent = v16
    v16 = Instance.new
    v21 = "Attachment"
    v16 = v16(v21)
    local v23 = v16
    v16 = Vector3.new(0, 0, 0)
    v23.Position = v16
    v23.Parent = v22
    v16 = Instance.new
    v21 = "Attachment"
    v16 = v16(v21)
    local v24 = v16
    v16 = (v17 - WorldPosition).magnitude
    v21 = 0
    v18 = 0
    local v25 = -v16
    v16 = Vector3.new(v21, v18, v25)
    v24.Position = v16
    v24.Parent = v22
    v16 = false
    v21 = nil
    v18 = nil

    if Handle then
        local Name = Handle.Parent.Name

        if if not v12 then SkinAssets.GunSkinMuzzleParticle:FindFirstChild(Name) else v12 ~= "" or SkinAssets.GunSkinMuzzleParticle:FindFirstChild(
            Name
        ) then
            v12 = if v12 ~= "" then v12 or Name else Name or v12 or Name

            if SkinAssets.GunSkinMuzzleParticle:FindFirstChild(v12) then
                if not IsReflecting then
                    if SkinAssets.GunSkinMuzzleParticle[v12]:FindFirstChild("Muzzle") then
                        v13 = Handle.Parent:FindFirstChild("Default") and Handle.Parent.Default:FindFirstChild(
                            "Mesh"
                        ) and Handle.Parent.Default.Mesh:FindFirstChild("Muzzle") or Handle:FindFirstChild(
                            "Muzzle"
                        )

                        if v13 then
                            for _, val in pairs(
                                (if SkinAssets.GunSkinMuzzleParticle[v12].Muzzle:FindFirstChild(
                                    "Different_GunMuzzle"
                                ) then SkinAssets.GunSkinMuzzleParticle[v12].Muzzle.Different_GunMuzzle[Name] else SkinAssets.GunSkinMuzzleParticle[v12].Muzzle):GetChildren()
                            ) do
                                local v29 = val:GetAttribute("EmitCount") or 1
                                local v30 = val:Clone()
                                v30.Parent = v13
                                v30:Emit(v29)
                                task.delay(v30.Lifetime.Max, function() -- line: 177
                                    -- upvalues:
                                    --  [1] v30 (copy)

                                    v30:Destroy()
                                end)
                            end
                        end
                    else
                        local children = SkinAssets.GunSkinMuzzleParticle[v12]:GetChildren()
                        local v31 = children[math.random(#children)]:Clone()
                        v31.Parent = v23
                        v31:Emit(v31.Rate)
                    end
                end

                v16 = true
            end

            if SkinAssets.GunBeam:FindFirstChild(v12) then
                if SkinAssets.GunBeam[v12].GunBeam:IsA("BasePart") then
                    v18 = { Parent = nil, Attachment0 = nil, Attachment1 = nil }

                    if SkinAssets.GunBeam[v12].GunBeam:FindFirstChild("Different_GunBeam") then
                        if SkinAssets.GunBeam[v12].GunBeam.Different_GunBeam[Name].GunBeam:IsA(
                            "BasePart"
                        ) then
                            v21 = SkinAssets.GunBeam[v12].GunBeam.Different_GunBeam[Name].GunBeam:Clone()
                        else
                            v18 = SkinAssets.GunBeam[v12].GunBeam.Different_GunBeam[Name].GunBeam:Clone()
                        end
                    else
                        v21 = SkinAssets.GunBeam[v12].GunBeam:Clone()
                    end
                else
                    v18 = SkinAssets.GunBeam[v12].GunBeam:Clone()
                end
            else
                v18 = ReplicatedStorage.GunBeam:Clone()
                v18.Color = BeamColor and ColorSequence.new(BeamColor) or v18.Color
            end
        else
            v18 = ReplicatedStorage.GunBeam:Clone()
            v18.Color = BeamColor and ColorSequence.new(BeamColor) or v18.Color
        end
    else
        v18 = nil
    end

    task.spawn(function() -- line: 222
        -- upvalues:
        --  [1] v21 (ref)
        --  [2] v17 (ref)
        --  [3] WorldPosition (copy)
        --  [4] InterpolateColor (ref)
        --  [5] TweenService (ref)
        --  [6] v14 (ref)
        --  [7] v15 (ref)
        --  [8] v12 (ref)
        --  [9] SkinAssets (ref)
        --  [10] v22 (copy)
        --  [11] Handle (copy)
        --  [12] v16 (ref)

        if v21 then
            local Magnitude_1 = (v17 - WorldPosition).magnitude
            local v35 = Magnitude_1 / 725
            v21.Anchored = true
            v21.CanCollide = false
            v21.CanQuery = false
            v21.CFrame = CFrame.new(WorldPosition, v17)
            local v38 = v21.CFrame * CFrame.new(0, 0, -Magnitude_1)
            v21.Parent = workspace.Ignored.Siren.Radius
            task.delay(v35 + 5, function() -- line: 232
                -- upvalues:
                --  [1] v21 (ref)

                v21:Destroy()
                v21 = nil
            end)

            if v21:GetAttribute("SpecialEffects") then
                for _, val_1 in pairs(v21:GetDescendants()) do
                    if val_1:IsA("Trail") and val_1:GetAttribute("ColorRandom") then
                        local ColorRandom = val_1:GetAttribute("ColorRandom")
                        val_1.Color = ColorRandom.new(InterpolateColor(ColorRandom, math.random()))
                    end
                end
            end

            local v41 = TweenService
            local v42 = v21
            local tweenInfo = TweenInfo.new(0.05, Enum.EasingStyle.Linear)
            local v44 = v41:Create(v42, tweenInfo, { CFrame = v21.CFrame * CFrame.new(0, 0, -0.1) })
            v44:Play()
            task.wait(0.05)

            if v44.PlaybackState ~= Enum.PlaybackState.Completed then
                v44:Pause()
            end

            local v45 = nil

            if if not _G.Reduce_Lag then v21:GetAttribute("LOWGFX") else not v21:GetAttribute(
                "NoSlow"
            ) or v21:GetAttribute("LOWGFX") then
                v21.CFrame = v38
            else
                v45 = TweenService:Create(
                    v21,
                    TweenInfo.new(v35, Enum.EasingStyle.Linear),
                    { CFrame = v38 }
                )
                v45:Play()
                task.wait(v35)
            end

            if
                v21:FindFirstChild("Impact")
                and v14
                and v15
                and v14.Parent
                and not v14.Parent:FindFirstChild("Humanoid")
            then
                if v45 and v45.PlaybackState ~= Enum.PlaybackState.Completed then
                    task.wait(0.05)
                end

                if not v21:FindFirstChild("NoNormal") then
                    v21.CFrame = CFrame.new(v17, v17 - v15)
                end

                for _, val_2 in pairs(v21.Impact:GetChildren()) do
                    if val_2:IsA("ParticleEmitter") then
                        val_2:Emit(val_2:GetAttribute("EmitCount") or 1)
                    end
                end
            else
                for _, val_3 in pairs(v21:GetChildren()) do
                    if val_3:IsA("BasePart") then
                        val_3.Transparency = 1
                    end
                end
            end

            if v21 then
                for _, val_4 in pairs(v21:GetDescendants()) do
                    if val_4:IsA("ParticleEmitter") then
                        val_4.Enabled = false
                    end
                end
            end
        else
            local v52 = v14
            local isDescendant = v14:IsDescendantOf(workspace.MAP)
            local v54 = v12

            if
                v52
                and isDescendant
                and v54
                and SkinAssets.GunBeam:FindFirstChild(v12)
                and SkinAssets.GunBeam[v12]:FindFirstChild("Impact")
            then
                local v57 = SkinAssets.GunBeam[v12].Impact:Clone()
                v57.Parent = workspace.Ignored
                v57:PivotTo(
                    CFrame.new(v17, v17 + v15 * 5) * CFrame.Angles(-1.5707963267948966, 0, 0)
                )

                for _, val_5 in pairs(v57:GetDescendants()) do
                    if val_5:IsA("ParticleEmitter") then
                        val_5:Emit(val_5:GetAttribute("EmitCount") or 1)
                    end
                end

                task.delay(1.5, function() -- line: 301
                    -- upvalues:
                    --  [1] v57 (ref)

                    v57:Destroy()
                    v57 = nil
                end)
            end
        end

        local New_1 = Instance.new("PointLight")
        New_1.Brightness = 0
        New_1.Range = 0
        New_1.Enabled = false
        New_1.Parent = v22
        local ShootBBGUI = Handle:FindFirstChild("ShootBBGUI")
        local v60 = ShootBBGUI

        if v60 then
            v60 = not v16

            if v60 then
                v60 = ShootBBGUI:FindFirstChild("Shoot")
            end
        end

        if v60 then
            v60.Size = UDim2.new(0, 0, 0, 0)
            v60.ImageTransparency = 1
            v60.Visible = true
            TweenService:Create(
                v60,
                TweenInfo.new(
                    0.4,
                    Enum.EasingStyle.Bounce,
                    Enum.EasingDirection.In,
                    0,
                    false,
                    0
                ),
                { Size = UDim2.new(1, 0, 1, 0), ImageTransparency = 0.4 }
            ):Play()
            TweenService:Create(
                New_1,
                TweenInfo.new(
                    0.4,
                    Enum.EasingStyle.Bounce,
                    Enum.EasingDirection.In,
                    0,
                    false,
                    0
                ),
                { Range = 0 }
            ):Play()
            wait(0.4)
            v22:Destroy()
            TweenService:Create(
                v60,
                TweenInfo.new(
                    0.2,
                    Enum.EasingStyle.Bounce,
                    Enum.EasingDirection.In,
                    0,
                    false,
                    0
                ),
                { Size = UDim2.new(1, 0, 1, 0), ImageTransparency = 1 }
            ):Play()
            wait(0.2)
            v60.Visible = false
        end
    end)
    v18.Attachment0 = v23
    v18.Attachment1 = v24
    v18.Name = "NewGunBeam"
    v18.Parent = v22

    if v10 and BulletColors_m.Get(v10) then
        if BulletColors_m.IsAnimated(v10) then
            local now = tick()
            task.spawn(function() -- line: 348
                -- upvalues:
                --  [1] v18 (ref)
                --  [2] now (copy)
                --  [3] BulletColors_m (ref)
                --  [4] v10 (ref)

                while true do
                    if not v18 or not v18.Parent then
                        break
                    end

                    v18.Color = BulletColors_m.GetColorSequence(v10, (tick() - now) * 0.2 % 1)
                    task.wait(0.03)
                end
            end)
        else
            v18.Color = BulletColors_m.GetColorSequence(v10)
        end
    end

    if Shooter == LocalPlayer.Character and workspace:GetServerTimeNow() - serverTimestamp > 0.95 then
        PlayShootAnimation(Handle)
    end

    if not t_2[Handle] then
        task.spawn(GunSoundPlay_m.SoundPlay, Handle, true)
        t_2[Handle] = true
        task.delay(0.021, function() -- line: 368
            -- upvalues:
            --  [1] t_2 (ref)
            --  [2] Handle (copy)

            t_2[Handle] = nil
        end)
    end

    if game.Lighting:GetAttribute("printhits") then
        local v65 = v14
        local g_print = print

        if v65 then
            v65 = v14:GetFullName()
        end

        g_print(v65)
    end

    return v17, v14, v15
end

return t_1
