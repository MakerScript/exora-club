-- Script Path: game:GetService("ReplicatedStorage").Storage.Modules.Dialect.GunManager
-- Took 0.09s to decompile.
-- Executor: Madium (2.0.0)

local v106, v112, v36, v38, v41, v42, v43, v44, v45, v46, v52, v63, v85, _
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local Debris = game:GetService("Debris")
local LocalPlayer = Players.LocalPlayer
require(ReplicatedStorage.Storage.Modules.InfoModule)
local TracersModule_m = require(ReplicatedStorage.Storage.Modules.Dialect.TracersModule)
local RagdollPrediction_m = require(ReplicatedStorage.Storage.Modules.Dialect.RagdollPrediction)
local t = setmetatable({}, { __mode = "k" })

local _ = function(arg1) --[[ dec ]] -- line: 19
    -- upvalues:
    --  [1] t (copy)
    --  [2] HttpService (copy)

    local Value = arg1.Value
    local v1 = t[arg1]

    if v1 and v1.raw == Value then
        return v1.t
    end

    local decodedValue = HttpService:JSONDecode(Value)
    t[arg1] = { raw = Value, t = decodedValue }

    return decodedValue
end

local t_2 = {
    GetPosition = function(_: Vector3) --[[ GetPosition ]] -- line: 35
        -- upvalues:
        --  [1] LocalPlayer (copy)

        return _G.MobileShiftLock and (workspace.CurrentCamera.CFrame.Position + workspace.CurrentCamera.CFrame.LookVector * 60).Unit or LocalPlayer:GetMouse().Hit.Position.Unit
    end
}
t_2["[Double-Barrel SG]"] = {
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
local color = Color3.fromRGB(255, 40, 40)
local color_1 = Color3.fromRGB(0, 170, 255)

local _ = function(n1: number) --[[ FormatDamageNumber ]] -- line: 45
    local v4 = math.round((tonumber(n1) or 0) * 10) / 10

    if math.abs(v4 - math.round(v4)) < 0.001 then
        return (tostring((math.round(v4))))
    end

    return string.format("%.1f", v4)
end

local t_13 = setmetatable({}, { __mode = "k" })
local v5 = 0

local _ = function(n2: number, n3: number, n4: number) --[[ CalculateDamage ]] -- line: 58
    if n3 > 0 then
        if n3 - n4 < 0 then
            return n2, 0
        end

        return math.max(0, n2 - n4 / 10), (math.max(0, n3 - n4))
    else
        if n2 <= n4 then
            return 0.5, n3
        end

        return math.max(0, n2 - n4), n3
    end
end

local function ClearPrediction(arg2) -- line: 67
    -- upvalues:
    --  [1] RagdollPrediction_m (copy)
    --  [2] t_13 (copy)

    if arg2.RenderConnection then
        arg2.RenderConnection:Disconnect()
        arg2.RenderConnection = nil
    end

    for _, val in arg2.Pending do
        val.Settled = true
    end

    table.clear(arg2.Pending)
    arg2.Humanoid:SetAttribute("PredictedHealth", nil)
    arg2.Humanoid:SetAttribute("PredictedArmor", nil)
    local v6 = false
    local v7 = RagdollPrediction_m
    local Humanoid = arg2.Humanoid

    if arg2.Humanoid.Health > 0 then
        v6 = arg2.Humanoid.Health <= 0.5
    end

    v7:Update(Humanoid, v6)

    if t_13[arg2.Humanoid] == arg2 then
        t_13[arg2.Humanoid] = nil
    end
end

local function ApplyPredictedState(arg3) -- line: 82
    -- upvalues:
    --  [1] RagdollPrediction_m (copy)

    local v8 = arg3.ServerHealth
    local v9 = arg3.ServerArmor
    local v10, v11

    for _, val_1 in arg3.Pending do
        local Damage = val_1.Damage

        if v9 > 0 then
            if v9 - Damage < 0 then
                v10 = v8
                v11 = 0
            else
                v10 = math.max(0, v8 - Damage / 10)
                v11 = math.max(0, v9 - Damage)
            end
        elseif v8 <= Damage then
            v10 = 0.5
            v11 = v9
        else
            v10 = math.max(0, v8 - Damage)
            v11 = v9
        end

        v8 = v10
        v9 = v11
    end

    arg3.ExpectedHealth = v8
    arg3.ExpectedArmor = v9
    arg3.Humanoid:SetAttribute("PredictedHealth", v8)
    arg3.Humanoid:SetAttribute("PredictedArmor", v9)
    RagdollPrediction_m:Update(arg3.Humanoid, if not (v8 <= 0.5) then false else true)
end

local _ = function(arg4) --[[ StartPredictionLock ]] -- line: 94
    -- upvalues:
    --  [1] RunService (copy)
    --  [2] ClearPrediction (copy)
    --  [3] ApplyPredictedState (copy)

    if arg4.RenderConnection then
        return
    end

    arg4.RenderConnection = RunService.RenderStepped:Connect(function() -- line: 96
        -- upvalues:
        --  [1] arg4 (copy)
        --  [2] ClearPrediction (ref)
        --  [3] ApplyPredictedState (ref)

        if _G.DissableDamagePrediction == true or not arg4.Humanoid.Parent then
            ClearPrediction(arg4)

            return
        end

        local clockTime = os.clock()

        for index = #arg4.Pending, 1, -1 do
            if clockTime - arg4.Pending[index].CreatedAt > 3 then
                ClearPrediction(arg4)

                return
            end
        end

        if #arg4.Pending == 0 then
            local v14 = arg4.Humanoid.Health
            local v15 = arg4.Armor and arg4.Armor.Value or 0
            local v16 = if v14 ~= arg4.ServerHealth then math.abs(v14 - arg4.ServerHealth) < 0.001 and true else true
            v14 = if v15 ~= arg4.ServerArmor then math.abs(v15 - arg4.ServerArmor) < 0.001 and true else true

            if
                not arg4.ConfirmedAt
                or (if not v16 then clockTime - arg4.ConfirmedAt > 0.75 else v14 or clockTime - arg4.ConfirmedAt > 0.75)
            then
                ClearPrediction(arg4)

                return
            end
        end

        ApplyPredictedState(arg4)
    end)
end

function t_2.PredictDamage(_: table, u1: userdata, n5: number) -- line: 125
    -- upvalues:
    --  [1] t_13 (copy)
    --  [2] v5 (ref)
    --  [3] ApplyPredictedState (copy)
    --  [4] RunService (copy)
    --  [5] ClearPrediction (copy)

    if _G.DissableDamagePrediction == true then
        return nil
    end

    local Parent = u1.Parent
    local g_typeof = typeof(n5)

    if not u1 or not Parent or g_typeof ~= "number" or n5 ~= n5 or n5 <= 0 or n5 == math.huge then
        return nil
    end

    if u1.Parent:FindFirstChildWhichIsA("ForceField") or u1.Health <= 0 then
        return nil
    end

    local v21 = u1.Parent:FindFirstChild("BodyEffects")
    local v22 = v21

    if v22 then
        v22 = v21:FindFirstChild("K.O")
    end

    if v22 and v22.Value then
        return nil
    end

    v22 = v21

    if v22 then
        v22 = v21:FindFirstChild("Armor")
    end

    v21 = t_13[u1]

    if not v21 then
        v21 = {
            Humanoid = u1,
            Armor = v22,
            ServerHealth = u1.Health,
            ServerArmor = v22 and v22.Value or 0,
            ExpectedHealth = u1.Health,
            ExpectedArmor = v22 and v22.Value or 0,
            Pending = {},
            Revision = -math.huge
        }
        t_13[u1] = v21
    end

    v5 += 1
    local ExpectedHealth = v21.ExpectedHealth
    local ExpectedArmor = v21.ExpectedArmor
    local v24, v25

    if ExpectedArmor > 0 then
        if ExpectedArmor - n5 < 0 then
            v24 = ExpectedHealth
            v25 = 0
        else
            v24 = math.max(0, ExpectedHealth - n5 / 10)
            v25 = math.max(0, ExpectedArmor - n5)
        end
    elseif n5 >= ExpectedHealth then
        v24 = 0.5
        v25 = ExpectedArmor
    else
        v24 = math.max(0, ExpectedHealth - n5)
        v25 = ExpectedArmor
    end

    v22 = {
        Id = nil,
        Damage = nil,
        State = nil,
        CreatedAt = nil,
        DisplayDamage = nil,
        DisplayType = nil,
        BeforeHealth = nil,
        BeforeArmor = nil,
        AfterHealth = nil,
        AfterArmor = nil
    }
    v22.Id, v22.Damage, v22.State = v5, n5, v21
    v22.CreatedAt = os.clock()
    v22.DisplayDamage = n5
    v22.DisplayType = if not (ExpectedArmor > 0) then "Normal" else "Armor"
    v22.BeforeHealth = ExpectedHealth
    v22.BeforeArmor = ExpectedArmor
    v22.AfterHealth = v24
    v22.AfterArmor = v25
    table.insert(v21.Pending, v22)
    ApplyPredictedState(v21)

    if v21.RenderConnection then
        return v22
    end

    v21.RenderConnection = RunService.RenderStepped:Connect(function() -- line: 96
        -- upvalues:
        --  [1] v21 (copy)
        --  [2] ClearPrediction (ref)
        --  [3] ApplyPredictedState (ref)

        if _G.DissableDamagePrediction == true or not v21.Humanoid.Parent then
            ClearPrediction(v21)

            return
        end

        local clockTime_1 = os.clock()

        for index_1 = #v21.Pending, 1, -1 do
            if clockTime_1 - v21.Pending[index_1].CreatedAt > 3 then
                ClearPrediction(v21)

                return
            end
        end

        if #v21.Pending == 0 then
            local v27 = v21.Humanoid.Health
            local v28 = v21.Armor and v21.Armor.Value or 0
            local v29 = if v27 ~= v21.ServerHealth then math.abs(v27 - v21.ServerHealth) < 0.001 and true else true
            v27 = if v28 ~= v21.ServerArmor then math.abs(v28 - v21.ServerArmor) < 0.001 and true else true

            if
                not v21.ConfirmedAt
                or (if not v29 then clockTime_1 - v21.ConfirmedAt > 0.75 else v27 or clockTime_1 - v21.ConfirmedAt > 0.75)
            then
                ClearPrediction(v21)

                return
            end
        end

        ApplyPredictedState(v21)
    end)

    return v22
end

function t_2.ReconcileDamageBatch(_, arg6, arg7) -- line: 159
    -- upvalues:
    --  [1] t_13 (copy)
    --  [2] ClearPrediction (copy)
    --  [3] ApplyPredictedState (copy)

    local v30 = nil

    for _, val_2 in arg6 do
        if val_2.State then
            v30 = v30 or val_2.State
            assert(v30 == val_2.State, "Prediction batch must share a target")
            val_2.Settled = true
        end
    end

    if not v30 or t_13[v30.Humanoid] ~= v30 then
        return
    end

    local t_15 = {}

    if
        typeof(arg7) == "table"
        and arg7.Humanoid == v30.Humanoid
        and typeof(arg7.Health) == "number"
        and typeof(arg7.Revision) == "number"
        and arg7.Revision >= v30.Revision
    then
        v30.Revision = arg7.Revision
        v30.ServerHealth = arg7.Health

        if typeof(arg7.Armor) == "number" then
            v30.ServerArmor = arg7.Armor
        end

        v30.ConfirmedAt = os.clock()

        if typeof(arg7.AcknowledgedPredictions) == "table" then
            for _, val_3 in arg7.AcknowledgedPredictions do
                t_15[val_3] = true
            end
        end
    end

    for index_2 = #v30.Pending, 1, -1 do
        local v33 = v30.Pending[index_2]

        if v33.Settled or t_15[v33.Id] then
            v33.Settled = true
            table.remove(v30.Pending, index_2)
        end
    end

    if _G.DissableDamagePrediction == true then
        ClearPrediction(v30)

        return
    end

    if #v30.Pending == 0 and not v30.ConfirmedAt then
        ClearPrediction(v30)

        return
    end

    ApplyPredictedState(v30)
end

function t_2.ReconcileDamage(arg8, arg9, arg10) -- line: 199
    if arg9 then
        arg8:ReconcileDamageBatch({ arg9 }, arg10)
    end
end

for _ = 1, setmetatable({}, {
    __call = function(...) --[[ __call ]] -- line: 205
        return 1
    end
})((function() -- line: 205
    -- upvalues:
    --  [1] t_2 (copy)
    --  [2] TweenService (copy)
    --  [3] Players (copy)
    --  [4] t (copy)
    --  [5] HttpService (copy)
    --  [6] Debris (copy)
    --  [7] color (copy)
    --  [8] color_1 (copy)
    --  [9] RunService (copy)
    --  [10] TracersModule_m (copy)

    function t_2.Raycast(
        _: table,
        u2: userdata,
        arg11: any,
        u3: userdata,
        n6: number
    ) -- line: 206
        local v34 = u2.Handle.Position + u2.Handle.CFrame:VectorToWorldSpace(
            u2.Handle.ShootFXGui.StudsOffsetWorldSpace
        )
        local raycastParams = RaycastParams.new()
        raycastParams.FilterType = Enum.RaycastFilterType.Exclude
        raycastParams.FilterDescendantsInstances = { u3.Character, u2, workspace.Blacklisted }
        raycastParams.IgnoreWater = true
        local ray = Ray.new(v34, (arg11 - v34).Unit * (n6 or 200))
        v34 = workspace:Raycast(ray.Origin, ray.Direction, raycastParams) or {
            Position = ray.Origin + ray.Direction
        }

        return v34
    end

    function t_2.ShootFXGui(_: table, u4: userdata) -- line: 221
        -- upvalues:
        --  [1] TweenService (ref)

        local Shoot = u4.Handle.ShootFXGui.Shoot
        local v35 = TweenService
        local tweenInfo = TweenInfo.new(0.175)
        local v36 = v35:Create(Shoot, tweenInfo, { Size = UDim2.new(1, 0, 1, 0) })
        local v37 = TweenService
        local tweenInfo_1 = TweenInfo.new(0.5)
        local v38 = v37:Create(Shoot, tweenInfo_1, { ImageTransparency = 1 })
        task.spawn(function() -- line: 226
            -- upvalues:
            --  [1] Shoot (copy)
            --  [2] v36 (copy)
            --  [3] v38 (copy)

            Shoot.Rotation = math.random(-360, 360)
            Shoot.ImageTransparency = 0
            Shoot.Size = UDim2.new(0.2, 0, 0.2, 0)
            v36:Play()
            v38:Play()
        end)
    end

    function t_2.BulletTrails(_, ...) -- line: 236
        -- upvalues:
        --  [1] TweenService (ref)

        local v41, v42, v43, v44, v45, v46 = ...

        if not v41 then
            return
        end

        task.delay(0.05, function() -- line: 241
            -- upvalues:
            --  [1] v41 (copy)
            --  [2] v43 (copy)
            --  [3] TweenService (ref)
            --  [4] v42 (copy)
            --  [5] v45 (copy)
            --  [6] v44 (copy)
            --  [7] v46 (copy)

            local v47 = nil

            if not v41:GetAttribute("Travel") then
                v41.CFrame = v43
            else
                v47 = TweenService:Create(
                    v41,
                    TweenInfo.new(v42, Enum.EasingStyle.Linear),
                    { CFrame = v43 }
                )
                v47:Play()
                task.wait(v42)
            end

            local v51

            if v41:FindFirstChild("Impact") and v45 and v44 and v45:IsDescendantOf(workspace.Map) then
                if v47 and v47.PlaybackState ~= Enum.PlaybackState.Completed then
                    task.wait(0.05)
                end

                if not v41:FindFirstChild("NoNormal") then
                    v41.CFrame = CFrame.new(v46, v46 - v44)
                end

                local g_next = next
                local descendants
                descendants, v51 = v41.Impact:GetDescendants()

                for _, val_4 in g_next, descendants, v51 do
                    if val_4:IsA("ParticleEmitter") then
                        val_4:Emit(val_4:GetAttribute("EmitCount") or 1)
                    end
                end
            else
                local g_next_1 = next
                local children
                children, v51 = v41:GetChildren()

                for _, val_5 in g_next_1, children, v51 do
                    if val_5:IsA("BasePart") then
                        val_5.Transparency = 1
                    end
                end
            end

            for _, val_6 in next, v41:GetDescendants() do
                if val_6:IsA("ParticleEmitter") then
                    val_6.Enabled = false
                end
            end
        end)
    end

    function t_2.CreateDamageNumber(
        t4: table,
        vec2: Vector3,
        n7: number,
        s1: string,
        arg13: any
    ) -- line: 283
        -- upvalues:
        --  [1] Players (ref)
        --  [2] t (ref)
        --  [3] HttpService (ref)
        --  [4] Debris (ref)
        --  [5] color (ref)
        --  [6] color_1 (ref)
        --  [7] TweenService (ref)
        --  [8] RunService (ref)

        local LocalPlayer_1 = Players.LocalPlayer
        local v52 = false
        pcall(function() -- line: 287
            -- upvalues:
            --  [1] LocalPlayer_1 (copy)
            --  [2] t (ref)
            --  [3] HttpService (ref)
            --  [4] v52 (ref)

            local SettingsTableNew = LocalPlayer_1.DataFolder.Information.SettingsTableNew
            local Value_1 = SettingsTableNew.Value
            local v54 = t[SettingsTableNew]
            local v55

            if v54 and v54.raw == Value_1 then
                v55 = v54.t
            else
                local decodedValue_1 = HttpService:JSONDecode(Value_1)
                t[SettingsTableNew] = { raw = Value_1, t = decodedValue_1 }
                v55 = decodedValue_1
            end

            v52 = if type(v55) == "table" then if type(v55.Settings) == "table" then v55.Settings.ShowDamage == false else false else false
        end)

        if v52 then
            return
        end

        n7 = tonumber(n7) or 0

        if n7 <= 0 then
            return
        end

        local Menu = LocalPlayer_1.PlayerGui:FindFirstChild("Menu")

        if not Menu then
            return
        end

        local clockTime_2 = os.clock()
        local v56 = t4._recentdmg or {}
        t4._recentdmg = v56
        v56 = t4._recentdmg

        for index_3 = #v56, 1, -1 do
            local v57 = v56[index_3]

            if clockTime_2 - v57.time > 0.15 or not v57.ind.Parent then
                table.remove(v56, index_3)
            else
                local v58 = if arg13 == nil then false else v57.key == arg13
                local v59 = if arg13 ~= nil then false else if v57.key ~= nil then false else (v57.pos - vec2).Magnitude < 8

                if v57.type == s1 and (v58 or v59) then
                    v57.total += n7
                    local v60 = math.round((tonumber(v57.total) or 0) * 10) / 10
                    local v61 = if math.abs(v60 - math.round(v60)) < 0.001 then tostring(
                        (math.round(v60))
                    ) else string.format("%.1f", v60)
                    local ceiling = math.ceil(#v61 / 2)
                    v57.ind.Left.Text = v61:sub(1, ceiling)
                    v57.ind.Right.Text = v61:sub(ceiling + 1)

                    return
                end
            end
        end

        local v63 = Menu.Main.Indicators.DamageIndicator:Clone()
        Debris:AddItem(v63, 3.15)
        local v64 = math.round((tonumber(n7) or 0) * 10) / 10
        local v65 = if math.abs(v64 - math.round(v64)) < 0.001 then tostring((math.round(v64))) else string.format(
            "%.1f",
            v64
        )
        local ceiling_1 = math.ceil(#v65 / 2)
        v63.Left.Text = v65:sub(1, ceiling_1)
        v63.Right.Text = v65:sub(ceiling_1 + 1)
        v63.Name = "IndicatorNew"
        v63.Visible = true
        v63.Parent = Menu.Main.Indicators
        table.insert(
            v56,
            { ind = v63, pos = vec2, total = n7, time = clockTime_2, type = s1, key = arg13 }
        )

        if s1 == "Normal" then
            local v67 = color
            v63.Left.TextColor3 = v67
            v63.Right.TextColor3 = v67
        end

        if s1 == "Armor" then
            v65 = color_1
            v63.Left.TextColor3 = v65
            v63.Right.TextColor3 = v65
        end

        local CurrentCamera = workspace.CurrentCamera
        local v68 = CurrentCamera and (CurrentCamera.CFrame.Position - vec2).Magnitude or 40
        local clampedValue = math.clamp(math.sqrt(40 / math.max(v68, 1)), 0.4, 1)
        task.spawn(function() -- line: 355
            -- upvalues:
            --  [1] v63 (copy)
            --  [2] TweenService (ref)
            --  [3] clampedValue (copy)
            --  [4] s1 (copy)

            v63.Size = UDim2.fromOffset(0, 0)
            TweenService:Create(
                v63,
                TweenInfo.new(0.15),
                { Size = UDim2.fromScale(clampedValue * 0.035, clampedValue * 0.035) }
            ):Play()
            task.delay(0.05, function() -- line: 359
                -- upvalues:
                --  [1] s1 (ref)
                --  [2] TweenService (ref)
                --  [3] v63 (ref)

                if s1 == "Normal" then
                    local tweenInfo_4 = TweenInfo.new(
                        0.3,
                        Enum.EasingStyle.Linear,
                        Enum.EasingDirection.Out,
                        0,
                        true
                    )
                    local t_25 = { TextColor3 = Color3.fromRGB(255, 70, 70) }
                    TweenService:Create(v63.Left, tweenInfo_4, t_25):Play()
                    local t_26 = { TextColor3 = Color3.fromRGB(255, 70, 70) }
                    TweenService:Create(v63.Right, tweenInfo_4, t_26):Play()
                end

                if s1 == "Armor" then
                    local tweenInfo_5 = TweenInfo.new(
                        0.3,
                        Enum.EasingStyle.Linear,
                        Enum.EasingDirection.Out,
                        0,
                        true
                    )
                    local t_27 = { TextColor3 = Color3.fromRGB(98, 200, 255) }
                    TweenService:Create(v63.Left, tweenInfo_5, t_27):Play()
                    local t_28 = { TextColor3 = Color3.fromRGB(98, 200, 255) }
                    TweenService:Create(v63.Right, tweenInfo_5, t_28):Play()
                end
            end)
            task.wait(0.175)
            TweenService:Create(
                v63,
                TweenInfo.new(0.15),
                { Size = UDim2.fromScale(clampedValue * 0.03, clampedValue * 0.025) }
            ):Play()
            task.wait(0.65)
            task.delay(0.25, function() -- line: 377
                -- upvalues:
                --  [1] TweenService (ref)
                --  [2] v63 (ref)

                TweenService:Create(v63.Left, TweenInfo.new(0.2), { TextTransparency = 1 }):Play()
                TweenService:Create(v63.Left.UIStroke, TweenInfo.new(0.2), { Transparency = 1 }):Play()
                TweenService:Create(v63.Right, TweenInfo.new(0.2), { TextTransparency = 1 }):Play()
                TweenService:Create(v63.Right.UIStroke, TweenInfo.new(0.2), { Transparency = 1 }):Play()
            end)

            for index_4 = 0, 1, 0.035 do
                if not v63.Parent then
                    break
                end

                local v82 = TweenService:GetValue(
                    index_4,
                    Enum.EasingStyle.Linear,
                    Enum.EasingDirection.Out
                )
                v63.Left.Position = UDim2.fromScale(0.125 - 0.55 * v82, 0.2 * v82)
                v63.Right.Position = UDim2.fromScale(0.39 + 0.55 * v82, 0.2 * v82)

                if v82 < 0.25 then
                    v63.Left.Rotation = -v82 * 10
                    v63.Right.Rotation = v82 * 10
                else
                    local Left_6 = v63.Left
                    Left_6.Rotation -= 10
                    local Right_6 = v63.Right
                    Right_6.Rotation += 10
                end

                task.wait(0.016666666666666666)
            end
        end)

        function v68() --[[ UpdatePosition ]] -- line: 404
            -- upvalues:
            --  [1] v63 (copy)
            --  [2] Menu (copy)
            --  [3] vec2 (copy)

            local CurrentCamera_1 = workspace.CurrentCamera

            if not CurrentCamera_1 or not v63:IsDescendantOf(Menu) then
                return
            end

            local screenPoint = CurrentCamera_1:WorldToScreenPoint(vec2)
            local AbsoluteSize = v63.AbsoluteSize
            v63.Position = UDim2.fromOffset(
                screenPoint.X - AbsoluteSize.X / 2,
                screenPoint.Y - AbsoluteSize.Y / 2
            )
        end

        v68()
        local RenderSteppedConnection = RunService.RenderStepped:Connect(v68)
        v63.Destroying:Once(function() -- line: 416
            -- upvalues:
            --  [1] RenderSteppedConnection (copy)

            RenderSteppedConnection:Disconnect()
        end)
    end

    function t_2.Shoot(t5: table, t6: table) -- line: 421
        -- upvalues:
        --  [1] t (ref)
        --  [2] HttpService (ref)
        --  [3] t_2 (ref)
        --  [4] TracersModule_m (ref)
        --  [5] Debris (ref)
        --  [6] TweenService (ref)

        local Character = t6.Player.Character
        local v85, Result = pcall(function() -- line: 428
            -- upvalues:
            --  [1] t6 (copy)
            --  [2] t (ref)
            --  [3] HttpService (ref)

            local EquipSkins = t6.Player.DataFolder.Information.EquipSkins
            local Value_2 = EquipSkins.Value
            local v84 = t[EquipSkins]

            if v84 and v84.raw == Value_2 then
                return v84.t
            end

            local decodedValue_2 = HttpService:JSONDecode(Value_2)
            t[EquipSkins] = { raw = Value_2, t = decodedValue_2 }

            return decodedValue_2
        end)
        local v86 = v85 and typeof(Result) == "table" and Result or {}

        if not t6.Handle.Parent then
            return
        end

        local Default = t6.Handle.Parent:FindFirstChild("Default")
        v85 = Default

        if v85 then
            v85 = Default:FindFirstChildWhichIsA("BasePart")
        end

        local v87 = t6.Forced

        if not v87 then
            local Handle

            if Default then
                if Default:FindFirstChild("Muzzle") then
                    v87 = Default:FindFirstChild("Muzzle").WorldPosition

                    if not v87 then
                        if v85 then
                            if v85:FindFirstChild("Muzzle") then
                                v87 = v85:FindFirstChild("Muzzle").WorldPosition

                                if not v87 then
                                    Handle = t6.Handle.ShootFXGui.StudsOffsetWorldSpace
                                    v87 = (t6.Handle.CFrame * CFrame.new(Handle)).Position
                                end
                            else
                                Handle = t6.Handle.ShootFXGui.StudsOffsetWorldSpace
                                v87 = (t6.Handle.CFrame * CFrame.new(Handle)).Position
                            end
                        else
                            Handle = t6.Handle.ShootFXGui.StudsOffsetWorldSpace
                            v87 = (t6.Handle.CFrame * CFrame.new(Handle)).Position
                        end
                    end
                elseif v85 then
                    if v85:FindFirstChild("Muzzle") then
                        v87 = v85:FindFirstChild("Muzzle").WorldPosition

                        if not v87 then
                            Handle = t6.Handle.ShootFXGui.StudsOffsetWorldSpace
                            v87 = (t6.Handle.CFrame * CFrame.new(Handle)).Position
                        end
                    else
                        Handle = t6.Handle.ShootFXGui.StudsOffsetWorldSpace
                        v87 = (t6.Handle.CFrame * CFrame.new(Handle)).Position
                    end
                else
                    Handle = t6.Handle.ShootFXGui.StudsOffsetWorldSpace
                    v87 = (t6.Handle.CFrame * CFrame.new(Handle)).Position
                end
            elseif v85 then
                if v85:FindFirstChild("Muzzle") then
                    v87 = v85:FindFirstChild("Muzzle").WorldPosition

                    if not v87 then
                        Handle = t6.Handle.ShootFXGui.StudsOffsetWorldSpace
                        v87 = (t6.Handle.CFrame * CFrame.new(Handle)).Position
                    end
                else
                    Handle = t6.Handle.ShootFXGui.StudsOffsetWorldSpace
                    v87 = (t6.Handle.CFrame * CFrame.new(Handle)).Position
                end
            else
                Handle = t6.Handle.ShootFXGui.StudsOffsetWorldSpace
                v87 = (t6.Handle.CFrame * CFrame.new(Handle)).Position
            end
        end

        if t6.EmitMuzzle ~= false then
            local Handle_1 = t6.Handle.Parent.Name

            if not table.find({ "[Raygun]", "[WaterGun]" }, Handle_1) then
                local Muzzle = t6.Handle:FindFirstChild("Muzzle")

                if Muzzle then
                    for _, val_7 in next, Muzzle:GetDescendants() do
                        if val_7:IsA("ParticleEmitter") then
                            val_7:Emit(val_7:GetAttribute("EmitCount") or 1)
                        end
                    end
                end
            end
        end

        local v103, v104, v105, v106

        if t6.Hit then
            v103 = t6.Hit
            v104 = t6.Position
            v105 = t6.Normal
        else
            if not t6.Mouse then
                return
            end

            local Handle_2 = t6.Handle.Parent
            v106 = t6.Range
            local raycastResult = t_2:Raycast(
                Handle_2,
                t6.Mouse,
                t6.Player,
                v106,
                t6.Offsets
            )
            local v107 = raycastResult and raycastResult.Normal or nil
            v105 = v107
            v107 = raycastResult and raycastResult.Instance or nil
            v103 = v107
            v107 = raycastResult and raycastResult.Position or v87 + (t6.AimPosition - v87).Unit * ((t6.Range or 200) - 1)
            v104 = v107
        end

        if typeof(v104) ~= "Vector3" then
            return
        end

        local BULLETRAYS_Part = Instance.new("Part")
        BULLETRAYS_Part.Anchored = true
        BULLETRAYS_Part.CanCollide = false
        BULLETRAYS_Part.CanQuery = false
        BULLETRAYS_Part.Size = Vector3.new(0.001, 0.001, 0.001)
        BULLETRAYS_Part.Transparency = 1
        BULLETRAYS_Part.Name = "BULLET_RAYS"
        BULLETRAYS_Part.CFrame = CFrame.new(v87)
        BULLETRAYS_Part.Parent = workspace.Blacklisted
        local Attachment = Instance.new("Attachment")
        Attachment.Position = Vector3.new(0, 0, 0)
        Attachment.Parent = BULLETRAYS_Part
        local Attachment_1 = Instance.new("Attachment")

        if v103 ~= nil then
            local v110 = BULLETRAYS_Part.CFrame:PointToObjectSpace(v104)
            Attachment_1.WorldPosition = v110
        else
            local v111 = BULLETRAYS_Part.CFrame:PointToObjectSpace(v104)
            Attachment_1.Position = v111
        end

        Attachment_1.Parent = BULLETRAYS_Part
        local v112 = t6.Handle.Parent.Name
        v106 = v112
        local v113 = script.Trails:FindFirstChild(v106)

        if not v113 then
            if v86[v112] then
                v106 = v86[v112]

                if typeof(v106) == "string" then
                    v106 = v86[v112]
                    v113 = script.Trails:FindFirstChild(v106) or false
                else
                    v113 = false
                end
            else
                v113 = false
            end
        end

        if v113 and v113:IsA("Folder") then
            v113 = v113:FindFirstChild(v112) or false
        end

        local v114 = v86[v112]
        v106 = TracersModule_m
        v86 = v106[v112]
        v112 = v114 and v86 and v86[v114] or nil
        v106 = nil

        if not v113 then
            v106 = Instance.new("Beam")
            v106.Name = "GunBeam"
            v106.FaceCamera = true
            v106.LightInfluence = 0.1
            v106.Segments = 1
            v106.Transparency = NumberSequence.new(0.81875, 0.225)
            v106.LightEmission = 1
            v106.TextureLength = 0.1
            v106.Width0 = 0
            v106.Width1 = 0.2
            v106.Attachment0 = Attachment
            v106.Attachment1 = Attachment_1
            v106.Parent = BULLETRAYS_Part
            task.spawn(function() -- line: 521
                -- upvalues:
                --  [1] v106 (ref)

                for index_5 = 0, 20 do
                    local v115 = index_5 / 20
                    v106.Transparency = NumberSequence.new(
                        v115 * 0.18125000000000002 + 0.81875,
                        v115 * 0.775 + 0.225
                    )
                    task.wait(0.02)
                end
            end)
        end

        Debris:AddItem(
            BULLETRAYS_Part,
            if not v113 then if not v112 then 0.4 else if v112.NoTween then 0.4 else 2 else 5
        )

        if not v113 then
            if not v112 then
                local New = ColorSequence.new
                local keypoint = ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 242, 90))
                v106.Color = New(
                    { keypoint, ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 209, 41)) }
                )
            else
                v106.Color = v112.ColorSequence
                v106.Transparency = v112.Transparency or 0
                v106.TextureLength = v112.TextureLength or 0.1
                v106.Brightness = v112.Brightness or 5
                v106.LightEmission = v112.LightEmission or 0

                if v112.Texture then
                    v106.Texture = v112.Texture or nil
                    v106.Width0 = v112.Width0 or 0.1
                    v106.Width1 = v112.Width1 or 0.1
                    v106.Segments = v112.Segments or 1
                    v106.TextureMode = Enum.TextureMode.Static
                end

                if not v112.NoTween then
                    task.delay(v112.TweenDelay or 0, function() -- line: 554
                        -- upvalues:
                        --  [1] TweenService (ref)
                        --  [2] v106 (ref)
                        --  [3] v112 (copy)

                        TweenService:Create(
                            v106,
                            TweenInfo.new(
                                v112.TweenTime or 0.8,
                                Enum.EasingStyle.Sine,
                                Enum.EasingDirection.Out
                            ),
                            { Width0 = 0, Width1 = 0 }
                        ):Play()
                    end)
                end
            end
        end

        pcall(function() -- line: 561
            -- upvalues:
            --  [1] t6 (copy)
            --  [2] v85 (copy)
            --  [3] t_2 (ref)

            if t6.EmitMuzzle == false then
                return
            end

            if v85 and v85:FindFirstChild("Muzzle") and v85:FindFirstChild("Muzzle"):IsA(
                "Attachment"
            ) then
                for _, val_8 in next, v85:FindFirstChild("Muzzle"):GetDescendants() do
                    if val_8:IsA("ParticleEmitter") then
                        val_8:Emit(val_8:GetAttribute("EmitCount") or 1)
                    end
                end

                return
            end

            t_2:ShootFXGui(t6.Handle.Parent)
        end)

        if not v113 and (not v112 or not v112.Texture) then
            v106.Texture = "rbxassetid://1215691065"
        end

        if v113 then
            local v123 = v113:Clone()
            v123.Position = v87
            v123.Anchored = true
            v123.Parent = workspace.Blacklisted
            t5:BulletTrails(
                v123,
                0.1,
                CFrame.new(v104 or nil),
                v105 or nil,
                v103 or nil,
                v104 or nil
            )
            Debris:AddItem(v123, 5)
        end

        if Character and Character.Parent then
            v113 = Character:FindFirstChild("BodyEffects")

            if v113 and v113:FindFirstChild("GunShotChanges") then
                local GunShotChanges = v113.GunShotChanges
                GunShotChanges.Value += 1
            end

            if v113 and v113:FindFirstChild("Movement") then
                local ReduceWalk_NumberValue = Instance.new("NumberValue")
                ReduceWalk_NumberValue.Name = "ReduceWalk"
                ReduceWalk_NumberValue.Parent = v113.Movement
                t5.Slowdown = ReduceWalk_NumberValue
                task.delay(t6.Handle.Parent:GetAttribute("Cooldown"), function() -- line: 606
                    -- upvalues:
                    --  [1] ReduceWalk_NumberValue (copy)

                    if ReduceWalk_NumberValue then
                        ReduceWalk_NumberValue:Destroy()
                    end
                end)
            end
        end

        return v104, v103, v105
    end
end)()) do
    break
end

if nil then
    warn("Property of DAT LLC")
end

return t_2
