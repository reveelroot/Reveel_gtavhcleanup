local vehicleModels = {
    [`police`] = true,
    [`police2`] = true,
    [`police3`] = true,
    [`police4`] = true,
    [`policeb`] = true,
    [`policeold1`] = true,
    [`policeold2`] = true,
    [`policet`] = true,
    [`riot`] = true,
    [`riot2`] = true,
    [`fbi`] = true,
    [`fbi2`] = true,
    [`pranger`] = true,
    [`sheriff`] = true,
    [`sheriff2`] = true,
    [`ambulance`] = true,
    [`firetruk`] = true
}

local pedModels = {
    [`s_m_y_cop_01`] = true,
    [`s_f_y_cop_01`] = true,
    [`s_m_y_hwaycop_01`] = true,
    [`s_m_y_sheriff_01`] = true,
    [`s_f_y_sheriff_01`] = true,
    [`s_m_y_swat_01`] = true,
    [`s_m_m_paramedic_01`] = true,
    [`s_m_y_fireman_01`] = true,
    [`s_m_m_ciasec_01`] = true,
    [`s_m_m_fibsec_01`] = true,
    [`s_m_m_security_01`] = true,
    [`s_m_y_blackops_01`] = true,
    [`s_m_y_blackops_02`] = true,
    [`s_m_y_blackops_03`] = true,
    [`s_m_m_armoured_01`] = true,
    [`s_m_m_armoured_02`] = true
}

CreateThread(function()
    for i = 1, 15 do
        EnableDispatchService(i, false)
    end

    SetGarbageTrucks(false)
    SetRandomBoats(false)
    SetRandomTrains(false)
end)

CreateThread(function()
    while true do
        SetCreateRandomCops(false)
        SetCreateRandomCopsOnScenarios(false)
        SetCreateRandomCopsNotOnScenarios(false)
        DistantCopCarSirens(false)
        Wait(0)
    end
end)

CreateThread(function()
    while true do
        Wait(1500)

        local vehicles = GetGamePool("CVehicle")

        for i = 1, #vehicles do
            local vehicle = vehicles[i]

            if DoesEntityExist(vehicle) then
                local model = GetEntityModel(vehicle)

                if vehicleModels[model] then
                    SetEntityAsMissionEntity(vehicle, true, true)
                    DeleteVehicle(vehicle)
                end
            end
        end

        local peds = GetGamePool("CPed")

        for i = 1, #peds do
            local ped = peds[i]

            if DoesEntityExist(ped) and not IsPedAPlayer(ped) then
                if pedModels[GetEntityModel(ped)] then
                    SetEntityAsMissionEntity(ped, true, true)
                    DeletePed(ped)
                end
            end
        end
    end
end)