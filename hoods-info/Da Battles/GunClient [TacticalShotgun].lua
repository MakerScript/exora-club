while true do
    if script.Parent == nil then
        break
    end

    script.Parent = nil
    task.wait()
end

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Debris = game:GetService("Debris")
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local v1 = Players.LocalPlayer.Character:FindFirstChild("[TacticalShotgun]") or Players.LocalPlayer.Backpack:FindFirstChild(
    "[TacticalShotgun]"
)
local SmallGunAim = ReplicatedStorage.ClientAnimations.SmallGunAim
local Parent = v1.Parent.Parent
local v2 = Parent.Character
local StudsOffsetWorldSpace = v1:WaitForChild("Handle"):WaitForChild("ShootBBGUI").StudsOffsetWorldSpace

if not v2 then
    v2 = Parent.CharacterAdded:Wait()
end

local BodyEffects = v2:WaitForChild("BodyEffects")
local animationTrack = v2:FindFirstChildWhichIsA("Humanoid"):LoadAnimation(SmallGunAim)
local t = setmetatable({}, { __mode = "k" })
local ClientAmmo = v1:GetAttribute("ClientAmmo")

if v1:GetAttribute("ClientAmmoEpoch") == nil then
    v1:SetAttribute("ClientAmmoEpoch", v1:GetAttribute("AmmoEpoch") or 0)
end

v1:GetAttributeChangedSignal("ClientAmmo"):Connect(function() -- line: 29
    -- upvalues:
    --  [1] v1 (copy)
    --  [2] ClientAmmo (ref)

    local ClientAmmo_2 = v1:GetAttribute("ClientAmmo")

    if ClientAmmo_2 > ClientAmmo then
        ClientAmmo = ClientAmmo_2
    end
end)
ReplicatedStorage:WaitForChild("MainEvent").OnClientEvent:Connect(function(arg1, arg2, arg3, arg4) -- line: 38
    -- upvalues:
    --  [1] v1 (copy)
    --  [2] ClientAmmo (ref)

    if
        arg1 ~= "AmmoCorrection"
        or arg2 ~= v1
        or arg4 ~= nil and arg4 ~= (v1:GetAttribute("ClientAmmoEpoch") or 0)
    then
        return
    end

    if arg3 ~= nil and arg3 < ClientAmmo then
        ClientAmmo = arg3
        v1:SetAttribute("ClientAmmo", ClientAmmo)
    end
end)

local function Hash(arg5) -- line: 55
    local v3 = 305419896
    local v4 = 2596069104

    for index = 1, #arg5 do
        local byteValue = string.byte(arg5, index)
        v3 = bit32.band(bit32.bxor(v3, byteValue) * 16777619, 4294967295)
        v4 = bit32.band(v4 * 33 + byteValue, 4294967295)
    end

    return string.format("%08x%08x", v3, v4)
end

local _ = function(arg6) --[[ Vec3Str ]] -- line: 64
    return string.format("%.3f,%.3f,%.3f", arg6.X, arg6.Y, arg6.Z)
end

local MainModule_m = require(ReplicatedStorage.MainModule)
local Weapons_m = require(ReplicatedStorage.Modules.Weapons)
local t_1 = {
    {
        Vector3.new(0, 0.09, 0),
        Vector3.new(0, 0.14, 0),
        Vector3.new(0, -0.3, 0),
        Vector3.new(0, -0.2199, 0),
        Vector3.new(0, 0.2, 0)
    },
    {
        Vector3.new(0, -0.15, 0),
        Vector3.new(0, 0.14, 0),
        Vector3.new(0, -0.28, 0),
        Vector3.new(0, -0.2199, 0),
        Vector3.new(0, 0.2, 0)
    },
    {
        Vector3.new(0.3, -0.045, 0),
        Vector3.new(-0.3799, -0.045, 0),
        Vector3.new(-0.3, -0.045, 0),
        Vector3.new(-0.2199, -0.045, 0),
        Vector3.new(0.2, -0.045, 0)
    },
    {
        Vector3.new(0.3, 0.045, 0),
        Vector3.new(-0.3799, 0.045, 0),
        Vector3.new(-0.28, 0.045, 0),
        Vector3.new(-0.18, 0.045, 0),
        Vector3.new(0.2, 0.045, 0)
    },
    {
        Vector3.new(-0.23, -0.2, 0),
        Vector3.new(-0.4, -0.33, 0),
        Vector3.new(0.12999, 0.2, 0),
        Vector3.new(0.05, 0.11999, 0),
        Vector3.new(-0.3199, -0.27, 0)
    },
    {
        Vector3.new(-0.23, -0.2, 0),
        Vector3.new(-0.3199, -0.27, 0),
        Vector3.new(0.12999, 0.2, 0),
        Vector3.new(0.05, 0.11999, 0),
        Vector3.new(0.2, 0.27, 0)
    },
    {
        Vector3.new(0.23, -0.2, 0),
        Vector3.new(0.31999, -0.27, 0),
        Vector3.new(-0.1299, 0.2, 0),
        Vector3.new(-0.05, 0.11999, 0),
        Vector3.new(-0.2, 0.27, 0)
    },
    {
        Vector3.new(0.23, -0.2, 0),
        Vector3.new(0.31999, -0.28, 0),
        Vector3.new(-0.1299, 0.2, 0),
        Vector3.new(0.14, -0.1199, 0),
        Vector3.new(-0.2, 0.27, 0)
    }
}

local function PlayVestTween(u1: userdata) -- line: 79
    -- upvalues:
    --  [1] t (copy)
    --  [2] TweenService (copy)

    if not u1 or t[u1] then
        return
    end

    t[u1] = true
    local v6 = TweenService:Create(u1, TweenInfo.new(0.25), { ImageTransparency = 0.3 })
    v6:Play()
    v6.Completed:Once(function() -- line: 93
        -- upvalues:
        --  [1] TweenService (ref)
        --  [2] u1 (copy)
        --  [3] t (ref)

        local v9 = TweenService:Create(u1, TweenInfo.new(0.25), { ImageTransparency = 1 })
        v9:Play()
        v9.Completed:Once(function() -- line: 97
            -- upvalues:
            --  [1] t (ref)
            --  [2] u1 (ref)

            t[u1] = nil
        end)
    end)
end

local HitMarker = Parent.PlayerGui:FindFirstChild("MainScreenGui").Aim.HitMarker

local function ShowHitmarker(arg7) -- line: 103
    -- upvalues:
    --  [1] Parent (copy)
    --  [2] HitMarker (copy)
    --  [3] TweenService (copy)

    if Parent.DataFolder.Information.Hitmarker.Value ~= 1 then
        return
    end

    HitMarker.Visible = true
    HitMarker.ImageTransparency = 0
    local v10 = Color3.fromRGB(255, 255, 255)
    local HitmarkerColor = Parent.DataFolder.Information:FindFirstChild("HitmarkerColor")

    if HitmarkerColor and HitmarkerColor.Value ~= "" then
        local Success, Result = pcall(Color3.fromHex, HitmarkerColor.Value)

        if Success then
            v10 = Result
        end
    end

    local v11 = Color3.fromRGB(128, 124, 255)
    local ArmorHitmarkerColor = Parent.DataFolder.Information:FindFirstChild("ArmorHitmarkerColor")
    local v12

    if ArmorHitmarkerColor and ArmorHitmarkerColor.Value ~= "" then
        local Success_1
        Success_1, v12 = pcall(Color3.fromHex, ArmorHitmarkerColor.Value)

        if Success_1 then
            v11 = v12
        end
    end

    v12 = arg7 and v11 or v10
    HitMarker.ImageColor3 = v12
    TweenService:Create(HitMarker, TweenInfo.new(0.7), { ImageTransparency = 1 }):Play()
end

v1.Activated:Connect(function() -- line: 132
    -- upvalues:
    --  [1] MainModule_m (copy)
    --  [2] BodyEffects (copy)
    --  [3] ClientAmmo (ref)
    --  [4] v1 (copy)
    --  [5] StudsOffsetWorldSpace (copy)
    --  [6] Players (copy)
    --  [7] v2 (copy)
    --  [8] Debris (copy)
    --  [9] t_1 (copy)
    --  [10] Weapons_m (copy)
    --  [11] Parent (copy)
    --  [12] ShowHitmarker (copy)
    --  [13] PlayVestTween (copy)
    --  [14] Hash (copy)

    if not MainModule_m.Activate(BodyEffects) then
        return
    end

    if ClientAmmo <= 0 then
        if not v1.Handle.NoAmmo.IsPlaying then
            v1.Handle.NoAmmo:Play()
        end

        return
    end

    local v16 = v1.Handle.CFrame
    local Position = v1.Handle.Position
    v16 = v16:VectorToWorldSpace(StudsOffsetWorldSpace)
    local v17 = Position + v16
    BodyEffects.GunFiring.Value = true
    local Value = Players.LocalPlayer.DataFolder.Information.AimDelay.Value

    if Value > 0 then
        task.wait(Value / 1000)

        if v1.Parent ~= v2 then
            local GunFiring = BodyEffects.GunFiring
            GunFiring.Value = false

            return
        end
    end

    local MousePos = _G.MousePos
    local v25 = ClientAmmo
    local v27 = v1:GetAttribute("ClientAmmoEpoch") or 0
    ClientAmmo -= 1
    v1:SetAttribute("ClientAmmo", ClientAmmo)
    task.spawn(function() -- line: 164
        -- upvalues:
        --  [1] BodyEffects (ref)
        --  [2] v1 (ref)
        --  [3] Debris (ref)

        local GunShotChanges = BodyEffects.GunShotChanges
        GunShotChanges.Value += 1
        local v30 = v1.Handle.ShootSound:Clone()
        v30.Parent = v1.Handle
        v30:Play()
        Debris:AddItem(v30, 2)
    end)
    local v35 = t_1[math.random(1, #t_1)]
    local t_10 = {}
    local t_11 = {}
    local t_12 = {}
    local t_13 = {}

    for index_1 = 1, 5 do
        local v36 = v17 + ((MousePos - v17).Unit * 5 - v35[index_1])
        t_10[index_1] = v36
        local v37 = Weapons_m
        local v38 = Parent
        local Distance = v1:GetAttribute("Distance")
        local v39 = v37:RaycastWithUnit(
            v38,
            v17,
            v36,
            Distance,
            v1
        )
        t_11[index_1] = v39
        t_12[index_1] = nil
        t_13[index_1] = nil

        if v39 then
            local Model = v39:FindFirstAncestorWhichIsA("Model")
            local v40 = Model

            if v40 then
                v40 = Model:FindFirstChildOfClass("Humanoid")
            end

            v36 = Model

            if v36 then
                v36 = Players:GetPlayerFromCharacter(Model)
            end

            if v40 and v36 and not MainModule_m.CheckTeam(v36, Players.LocalPlayer) then
                local v41 = Model:FindFirstChild("BodyEffects")
                local v42 = v41

                if v42 then
                    v42 = v41:FindFirstChild("Armor")
                end

                v41 = v42 and v42.Value > 0
                ShowHitmarker(v41)

                if v41 then
                    v42 = Model:FindFirstChild("HumanoidRootPart")

                    if v42 then
                        v42 = Model.HumanoidRootPart:FindFirstChild("DefenseBBGUI")

                        if v42 then
                            v42 = Model.HumanoidRootPart.DefenseBBGUI:FindFirstChild("Vest")
                        end
                    end

                    if v42 then
                        PlayVestTween(v42)
                    end
                end
            end
        end
    end

    task.spawn(function() -- line: 224
        -- upvalues:
        --  [1] t_10 (copy)
        --  [2] Parent (ref)
        --  [3] v25 (copy)
        --  [4] v27 (copy)
        --  [5] v17 (copy)
        --  [6] Hash (ref)
        --  [7] v1 (ref)
        --  [8] t_11 (copy)
        --  [9] t_12 (copy)
        --  [10] t_13 (copy)
        --  [11] ClientAmmo (ref)

        local v43 = ""

        for _, val in pairs(t_10) do
            v43 ..= string.format("%.3f,%.3f,%.3f", val.X, val.Y, val.Z) .. ";"
        end

        local str = tostring(math.random(1, 1000000000))
        local v45 = v17
        local UserId = Parent.UserId
        local v48 = "goliathundermineprofane" .. "|" .. str .. "|" .. UserId .. "|" .. v25 .. "|" .. v27 .. "|" .. string.format(
            "%.3f,%.3f,%.3f",
            v45.X,
            v45.Y,
            v45.Z
        ) .. "|" .. v43
        v43 = Hash(v48)
        local Success_2, _, v49 = pcall(function() -- line: 234
            -- upvalues:
            --  [1] v1 (ref)
            --  [2] v17 (ref)
            --  [3] t_10 (ref)
            --  [4] v25 (ref)
            --  [5] v27 (ref)
            --  [6] t_11 (ref)
            --  [7] t_12 (ref)
            --  [8] t_13 (ref)
            --  [9] str (copy)
            --  [10] v43 (copy)

            return v1.Shoot:InvokeServer(
                {
                    StartPoint = v17,
                    EndPoints = t_10,
                    ClientAmmo = v25,
                    AmmoEpoch = v27,
                    Parts = t_11,
                    Positions = t_12,
                    Normals = t_13,
                    Nonce = str,
                    Hash = v43
                }
            )
        end)

        if
            Success_2
            and v27 == (v1:GetAttribute("ClientAmmoEpoch") or 0)
            and v49 ~= nil
            and v49 < ClientAmmo
        then
            ClientAmmo = v49
            v1:SetAttribute("ClientAmmo", ClientAmmo)
        end
    end)
    task.delay(v1:GetAttribute("Cooldown"), function() -- line: 255
        -- upvalues:
        --  [1] BodyEffects (ref)

        BodyEffects.GunFiring.Value = false
    end)
end)
v1.Equipped:Connect(function() -- line: 260
    -- upvalues:
    --  [1] animationTrack (copy)

    if not animationTrack.IsPlaying then
        animationTrack:Play()
    end
end)
v1.Unequipped:Connect(function() -- line: 266
    -- upvalues:
    --  [1] animationTrack (copy)

    if animationTrack.IsPlaying then
        animationTrack:Stop()
        animationTrack:Destroy()
    end
end)
