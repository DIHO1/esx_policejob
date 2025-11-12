ESX = nil
local PlayerData = {}

Citizen.CreateThread(function()
  while ESX == nil do
    TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
    Citizen.Wait(0)
  end

  while ESX.GetPlayerData().job == nil do
    Citizen.Wait(10)
  end

  PlayerData = ESX.GetPlayerData()
end)

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
  PlayerData = xPlayer
end)

RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function(job)
  PlayerData.job = job
end)

Citizen.CreateThread(function()
  for k, v in pairs(Config.PoliceStations) do
    local blip = AddBlipForCoord(v.Blip.Pos.x, v.Blip.Pos.y, v.Blip.Pos.z)
    SetBlipSprite(blip, v.Blip.Sprite)
    SetBlipDisplay(blip, v.Blip.Display)
    SetBlipScale(blip, v.Blip.Scale)
    SetBlipColour(blip, v.Blip.Colour)
    SetBlipAsShortRange(blip, true)
    BeginTextCommandSetBlipName('STRING')
    AddTextComponentSubstringPlayerName(v.Blip.Name)
    EndTextCommandSetBlipName(blip)
  end
end)

Citizen.CreateThread(function()
  while true do
    Citizen.Wait(0)
    if PlayerData.job and PlayerData.job.name == 'police' then
      for k, v in pairs(Config.PoliceStations) do
        local distance = #(GetEntityCoords(PlayerPedId()) - v.Cloakroom.Pos)
        if distance < 10.0 then
          DrawMarker(1, v.Cloakroom.Pos.x, v.Cloakroom.Pos.y, v.Cloakroom.Pos.z - 1.0, 0.0, 0.0, 0.0, 0.0, 180.0, 0.0, 1.0, 1.0, 1.0, 0, 0, 255, 100, false, true, 2, false, false, false, false)
          if distance < 1.5 then
            ESX.ShowHelpNotification(_U('cloakroom'))
            if IsControlJustReleased(0, 38) then
              OpenCloakroomMenu()
            end
          end
        end
      end
    end
  end
end)

Citizen.CreateThread(function()
  for k, v in pairs(Config.PoliceStations) do
    RequestModel(GetHashKey('s_m_y_cop_01'))
    while not HasModelLoaded(GetHashKey('s_m_y_cop_01')) do
      Citizen.Wait(1)
    end
    local ped = CreatePed(4, GetHashKey('s_m_y_cop_01'), v.VehicleSpawner.Pos.x, v.VehicleSpawner.Pos.y, v.VehicleSpawner.Pos.z - 1, v.VehicleSpawner.Heading, false, true)
    SetEntityAsMissionEntity(ped, true, true)
    SetPedRandomComponentVariation(ped, 0)
    SetPedRandomProps(ped)
    FreezeEntityPosition(ped, true)
    SetEntityInvincible(ped, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
  end
end)

Citizen.CreateThread(function()
  while true do
    Citizen.Wait(0)
    if PlayerData.job and PlayerData.job.name == 'police' then
      for k, v in pairs(Config.PoliceStations) do
        local distance = #(GetEntityCoords(PlayerPedId()) - v.VehicleSpawner.Pos)
        if distance < 10.0 then
          DrawMarker(1, v.VehicleSpawner.Pos.x, v.VehicleSpawner.Pos.y, v.VehicleSpawner.Pos.z - 1.0, 0.0, 0.0, 0.0, 0.0, 180.0, 0.0, 1.0, 1.0, 1.0, 0, 0, 255, 100, false, true, 2, false, false, false, false)
          if distance < 1.5 then
            ESX.ShowHelpNotification(_U('vehicle_spawner'))
            if IsControlJustReleased(0, 38) then
              OpenVehicleSpawnerMenu(k)
            end
          end
        end
      end
    end
  end
end)

function OpenVehicleSpawnerMenu(station)
  local elements = {}
  for i=1, #Config.PoliceStations[station].Vehicles, 1 do
    local vehicle = Config.PoliceStations[station].Vehicles[i]
    if PlayerData.job.grade >= vehicle.grade then
      table.insert(elements, {label = vehicle.label, model = vehicle.model})
    end
  end
  SendNUIMessage({
    action = 'openGarage',
    vehicles = elements,
    station = station
  })
  SetNuiFocus(true, true)
end

RegisterNUICallback('spawnVehicle', function(data, cb)
  ESX.TriggerServerCallback('esx_policejob:spawnVehicle', function(success)
    if success then
      -- success
    else
      -- failed
    end
  end, data.model, data.station)
  cb('ok')
end)

RegisterNetEvent('esx_policejob:spawnVehicle')
AddEventHandler('esx_policejob:spawnVehicle', function(model, station)
  local vehicle = ESX.Game.SpawnVehicle(model, Config.PoliceStations[station].VehicleSpawner.Pos, Config.PoliceStations[station].VehicleSpawner.Heading, function(vehicle)
    local plate = 'LSPD' .. math.random(100, 999)
    SetVehicleNumberPlateText(vehicle, plate)
    SetVehicleDirtLevel(vehicle, 0.0)
    TriggerEvent('carkey:addKey', GetVehicleNumberPlateText(vehicle))
    TaskWarpPedIntoVehicle(PlayerPedId(), vehicle, -1)
  end)
end)

RegisterNUICallback('closeMenu', function(data, cb)
  SetNuiFocus(false, false)
  cb('ok')
end)

Citizen.CreateThread(function()
  while true do
    Citizen.Wait(0)
    if PlayerData.job and PlayerData.job.name == 'police' and PlayerData.job.grade_name == 'boss' then
      for k, v in pairs(Config.PoliceStations) do
        local distance = #(GetEntityCoords(PlayerPedId()) - v.BossMenu.Pos)
        if distance < 10.0 then
          DrawMarker(1, v.BossMenu.Pos.x, v.BossMenu.Pos.y, v.BossMenu.Pos.z - 1.0, 0.0, 0.0, 0.0, 0.0, 180.0, 0.0, 1.0, 1.0, 1.0, 0, 0, 255, 100, false, true, 2, false, false, false, false)
          if distance < 1.5 then
            ESX.ShowHelpNotification(_U('boss_menu'))
            if IsControlJustReleased(0, 38) then
              ESX.TriggerServerCallback('esx_society:getEmployees', function(employees)
                SendNUIMessage({
                  action = 'openBossMenu',
                  employees = employees
                })
                SetNuiFocus(true, true)
              end, 'police')
            end
          end
        end
      end
    end
  end
end)

RegisterNUICallback('promoteEmployee', function(data, cb)
  ESX.TriggerServerCallback('esx_society:promote', function()
  end, data.identifier)
  cb('ok')
end)

RegisterNUICallback('fireEmployee', function(data, cb)
  ESX.TriggerServerCallback('esx_society:fire', function()
  end, data.identifier)
  cb('ok')
end)

function OpenCloakroomMenu()
  TriggerEvent('illenium-appearance:open')
end
