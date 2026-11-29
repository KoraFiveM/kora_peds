-- Kora add-on peds. Credits: README.md (must stay intact, see LICENSE).
KoraPeds = {
    Pelvis = 11816,
    TailDict = 'kora_tail',  -- one clip dictionary, one clip per tail (Config.Peds TailClip)
    Tails = {},          -- ped -> { prop, def }
    ByModel = {},
}
for _, def in ipairs(Config.Peds) do KoraPeds.ByModel[def.Model] = def end

-- Set the local player's model; index into Config.Peds (1 = female, 2 = male).
RegisterNetEvent('kora_peds:apply', function(index)
    local def = Config.Peds[index]
    if not def then return end
    if not IsModelInCdimage(def.Model) then
        if Config.Debug then print('[kora_peds] model not streamed') end -- print-ok: debug only
        return
    end
    RequestModel(def.Model)
    while not HasModelLoaded(def.Model) do Wait(0) end
    SetPlayerModel(PlayerId(), def.Model)
    SetPedDefaultComponentVariation(PlayerPedId())
    SetModelAsNoLongerNeeded(def.Model)
end)

function KoraPeds.RemoveTail(ped)
    local tail = KoraPeds.Tails[ped]
    if tail and DoesEntityExist(tail.prop) then DeleteEntity(tail.prop) end
    KoraPeds.Tails[ped] = nil
end

function KoraPeds.AddTail(ped, def)
    RequestModel(def.TailModel)
    RequestAnimDict(KoraPeds.TailDict)
    if not HasModelLoaded(def.TailModel) or not HasAnimDictLoaded(KoraPeds.TailDict) then return end
    -- local on every client: a networked prop crashes other clients on resource restart
    local at = GetEntityCoords(ped)
    local prop = CreateObjectNoOffset(def.TailModel, at.x, at.y, at.z, false, false, false)
    SetEntityCollision(prop, false, false)
    SetModelAsNoLongerNeeded(def.TailModel)
    local o = def.Offset
    AttachEntityToEntity(prop, ped, GetPedBoneIndex(ped, KoraPeds.Pelvis), o.x, o.y, o.z, 0.0, 0.0, 0.0, false, false, false, false, 2, true)
    KoraPeds.Tails[ped] = { prop = prop, def = def }
end

-- The looping sway clip does all the motion, so the only script work is this scan.
CreateThread(function()
    while Config.Tails do
        local me = GetEntityCoords(PlayerPedId())
        local wanted = {}
        for _, player in ipairs(GetActivePlayers()) do
            local ped = GetPlayerPed(player)
            local def = KoraPeds.ByModel[GetEntityModel(ped)]
            if def then
                if #(GetEntityCoords(ped) - me) < Config.TailRange then
                    wanted[ped] = true
                    local tail = KoraPeds.Tails[ped]
                    if tail and tail.def ~= def then KoraPeds.RemoveTail(ped) tail = nil end
                    if not tail then KoraPeds.AddTail(ped, def) tail = KoraPeds.Tails[ped] end
                    if tail then
                        local visible = IsEntityVisible(ped)
                        if IsEntityVisible(tail.prop) ~= visible then SetEntityVisible(tail.prop, visible, false) end
                        if not IsEntityPlayingAnim(tail.prop, KoraPeds.TailDict, def.TailClip, 3) then
                            PlayEntityAnim(tail.prop, def.TailClip, KoraPeds.TailDict, 8.0, true, true, false, 0.0, 0)
                        end
                    end
                end
            end
        end
        for ped in pairs(KoraPeds.Tails) do
            if not wanted[ped] then KoraPeds.RemoveTail(ped) end
        end
        Wait(Config.TailScan)
    end
end)

AddEventHandler('onResourceStop', function(name)
    if name ~= GetCurrentResourceName() then return end
    for ped in pairs(KoraPeds.Tails) do KoraPeds.RemoveTail(ped) end
    for _, def in ipairs(Config.Peds) do SetModelAsNoLongerNeeded(def.TailModel) end
    RemoveAnimDict(KoraPeds.TailDict)
end)
