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
local v1 = Players.LocalPlayer.Character:FindFirstChild("[Revolver]") or Players.LocalPlayer.Backpack:FindFirstChild(
    "[Revolver]"
)
local LocalPlayer = Players.LocalPlayer
local v2 = LocalPlayer.Character
local StudsOffsetWorldSpace = v1:WaitForChild("Handle"):WaitForChild("ShootBBGUI").StudsOffsetWorldSpace

if not v2 then
    v2 = LocalPlayer.CharacterAdded:Wait()
end

local BodyEffects = v2:WaitForChild("BodyEffects")
local t = setmetatable({}, { __mode = "k" })
local ClientAmmo = v1:GetAttribute("ClientAmmo")

if v1:GetAttribute("ClientAmmoEpoch") == nil then
    v1:SetAttribute("ClientAmmoEpoch", v1:GetAttribute("AmmoEpoch") or 0)
end

v1:GetAttributeChangedSignal("ClientAmmo"):Connect(function() -- line: 25
    -- upvalues:
    --  [1] v1 (copy)
    --  [2] ClientAmmo (ref)

    local ClientAmmo_2 = v1:GetAttribute("ClientAmmo")

    if ClientAmmo_2 > ClientAmmo then
        ClientAmmo = ClientAmmo_2
    end
end)
ReplicatedStorage:WaitForChild("MainEvent").OnClientEvent:Connect(function(arg1, arg2, arg3, arg4) -- line: 33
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

local function Hash(arg5) -- line: 50
    local v3 = 305419896
    local v4 = 2596069104

    for index = 1, #arg5 do
        local byteValue = string.byte(arg5, index)
        v3 = bit32.band(bit32.bxor(v3, byteValue) * 16777619, 4294967295)
        v4 = bit32.band(v4 * 33 + byteValue, 4294967295)
    end

    return string.format("%08x%08x", v3, v4)
end

local _ = function(arg6) --[[ Vec3Str ]] -- line: 59
    return string.format("%.3f,%.3f,%.3f", arg6.X, arg6.Y, arg6.Z)
end

local HitMarker = LocalPlayer.PlayerGui:FindFirstChild("MainScreenGui").Aim.HitMarker
local MainModule_m = require(ReplicatedStorage.MainModule)
local Weapons_m = require(ReplicatedStorage.Modules.Weapons)

local function PlayVestTween(u1: userdata) -- line: 71
    -- upvalues:
    --  [1] t (copy)
    --  [2] TweenService (copy)

    if not u1 or t[u1] then
        return
    end

    t[u1] = true
    local v6 = TweenService:Create(u1, TweenInfo.new(0.25), { ImageTransparency = 0.3 })
    v6:Play()
    v6.Completed:Once(function() -- line: 85
        -- upvalues:
        --  [1] TweenService (ref)
        --  [2] u1 (copy)
        --  [3] t (ref)

        local v9 = TweenService:Create(u1, TweenInfo.new(0.25), { ImageTransparency = 1 })
        v9:Play()
        v9.Completed:Once(function() -- line: 89
            -- upvalues:
            --  [1] t (ref)
            --  [2] u1 (ref)

            t[u1] = nil
        end)
    end)
end

local function ShowHitmarker(arg7) -- line: 95
    -- upvalues:
    --  [1] LocalPlayer (copy)
    --  [2] HitMarker (copy)
    --  [3] TweenService (copy)

    if LocalPlayer.DataFolder.Information.Hitmarker.Value ~= 1 then
        return
    end

    HitMarker.Visible = true
    HitMarker.ImageTransparency = 0
    local v10 = Color3.fromRGB(255, 255, 255)
    local HitmarkerColor = LocalPlayer.DataFolder.Information:FindFirstChild("HitmarkerColor")

    if HitmarkerColor and HitmarkerColor.Value ~= "" then
        local Success, Result = pcall(Color3.fromHex, HitmarkerColor.Value)

        if Success then
            v10 = Result
        end
    end

    local v11 = Color3.fromRGB(128, 124, 255)
    local ArmorHitmarkerColor = LocalPlayer.DataFolder.Information:FindFirstChild(
        "ArmorHitmarkerColor"
    )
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

v1.Activated:Connect(function() -- line: 124
    -- upvalues:
    --  [1] MainModule_m (copy)
    --  [2] BodyEffects (copy)
    --  [3] ClientAmmo (ref)
    --  [4] v1 (copy)
    --  [5] StudsOffsetWorldSpace (copy)
    --  [6] Players (copy)
    --  [7] v2 (copy)
    --  [8] Debris (copy)
    --  [9] Weapons_m (copy)
    --  [10] LocalPlayer (copy)
    --  [11] ShowHitmarker (copy)
    --  [12] PlayVestTween (copy)
    --  [13] Hash (copy)

    if not MainModule_m.Activate(BodyEffects) then
        return
    end

    if ClientAmmo <= 0 then
        if not v1.Handle.NoAmmo.IsPlaying then
            v1.Handle.NoAmmo:Play()
        end

        return
    end

    local v19 = v1.Handle.Muzzle.WorldPosition

    if not v19 then
        if v1.Default:FindFirstChild("Muzzle", true) then
            v19 = v1.Default:FindFirstChild("Muzzle", true).WorldPosition or v1.Handle.Position + v1.Handle.CFrame:VectorToWorldSpace(
                StudsOffsetWorldSpace
            )
        else
            v19 = v1.Handle.Position + v1.Handle.CFrame:VectorToWorldSpace(StudsOffsetWorldSpace)
        end
    end

    BodyEffects.GunFiring.Value = true
    local Value = Players.LocalPlayer.DataFolder.Information.AimDelay.Value

    if Value > 0 then
        task.wait(Value / 1000)

        if v1.Parent ~= v2 then
            BodyEffects.GunFiring.Value = false

            return
        end
    end

    local v20 = _G.MousePos
    local v21 = ClientAmmo
    local v22 = v1:GetAttribute("ClientAmmoEpoch") or 0
    ClientAmmo -= 1
    v1:SetAttribute("ClientAmmo", ClientAmmo)
    local Unit = (v20 - v19).Unit
    local Distance = v1:GetAttribute("Distance")
    local v23 = v19 + Unit * math.min((v20 - v19).Magnitude, Distance)
    task.spawn(function() -- line: 159
        -- upvalues:
        --  [1] BodyEffects (ref)
        --  [2] v1 (ref)
        --  [3] Debris (ref)

        local GunShotChanges = BodyEffects.GunShotChanges
        GunShotChanges.Value += 1
        local v24 = v1.Handle.ShootSound:Clone()
        v24.Parent = v1.Handle
        v24:Play()
        Debris:AddItem(v24, 2)
    end)
    local v25, v26, v27 = Weapons_m:RaycastWithUnit(
        LocalPlayer,
        v19,
        v20,
        Distance,
        v1
    )

    if v25 then
        local Model = v25:FindFirstAncestorWhichIsA("Model")
        local v28 = Model

        if v28 then
            v28 = Model:FindFirstChildOfClass("Humanoid")
        end

        v20 = Model

        if v20 then
            v20 = Players:GetPlayerFromCharacter(Model)
        end

        if v28 and v20 and not MainModule_m.CheckTeam(v20, LocalPlayer) then
            local v29 = Model:FindFirstChild("BodyEffects")
            local v30 = v29

            if v30 then
                v30 = v29:FindFirstChild("Armor")
            end

            v29 = v30 and v30.Value > 0
            ShowHitmarker(v29)

            if v29 then
                v30 = Model:FindFirstChild("HumanoidRootPart")

                if v30 then
                    v30 = Model.HumanoidRootPart:FindFirstChild("DefenseBBGUI")

                    if v30 then
                        v30 = Model.HumanoidRootPart.DefenseBBGUI:FindFirstChild("Vest")
                    end
                end

                if v30 then
                    PlayVestTween(v30)
                end
            end
        end
    end

    task.spawn(function() -- line: 194
        -- upvalues:
        --  [1] LocalPlayer (ref)
        --  [2] v21 (copy)
        --  [3] v22 (copy)
        --  [4] v19 (copy)
        --  [5] v23 (copy)
        --  [6] Hash (ref)
        --  [7] v1 (ref)
        --  [8] v25 (copy)
        --  [9] v26 (copy)
        --  [10] v27 (copy)
        --  [11] ClientAmmo (ref)

        local str = tostring(math.random(1, 1000000000))
        local v31 = v19
        local UserId = LocalPlayer.UserId
        local v32 = v21
        local v33 = v22
        local formattedText = string.format("%.3f,%.3f,%.3f", v31.X, v31.Y, v31.Z)
        local v34 = v23
        local v35 = "leverjellymask" .. "|" .. str .. "|" .. UserId .. "|" .. v32 .. "|" .. v33 .. "|" .. formattedText .. "|" .. string.format(
            "%.3f,%.3f,%.3f",
            v34.X,
            v34.Y,
            v34.Z
        )
        local v36 = Hash(v35)
        local Success_2, _, v37 = pcall(function() -- line: 199
            -- upvalues:
            --  [1] v1 (ref)
            --  [2] v19 (ref)
            --  [3] v23 (ref)
            --  [4] v21 (ref)
            --  [5] v22 (ref)
            --  [6] v25 (ref)
            --  [7] v26 (ref)
            --  [8] v27 (ref)
            --  [9] str (copy)
            --  [10] v36 (copy)

            return v1.Shoot:InvokeServer(
                {
                    StartPoint = v19,
                    EndPoint = v23,
                    ClientAmmo = v21,
                    AmmoEpoch = v22,
                    Part = v25,
                    Position = v26,
                    Normal = v27,
                    Nonce = str,
                    Hash = v36
                }
            )
        end)

        if
            Success_2
            and v22 == (v1:GetAttribute("ClientAmmoEpoch") or 0)
            and v37 ~= nil
            and v37 < ClientAmmo
        then
            ClientAmmo = v37
            v1:SetAttribute("ClientAmmo", ClientAmmo)
        end
    end)
    task.delay(v1:GetAttribute("Cooldown"), function() -- line: 220
        -- upvalues:
        --  [1] BodyEffects (ref)

        BodyEffects.GunFiring.Value = false
    end)
end)
