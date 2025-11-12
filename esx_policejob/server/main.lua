ESX = nil

TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

ESX.RegisterServerCallback('esx_policejob:getPlayerData', function(source, cb)
  local xPlayer = ESX.GetPlayerFromId(source)
  local data = {
    job = xPlayer.getJob()
  }
  cb(data)
end)


ESX.RegisterServerCallback('esx_policejob:spawnVehicle', function(source, cb, model, station)
  local xPlayer = ESX.GetPlayerFromId(source)
  local job = xPlayer.getJob().name
  local grade = xPlayer.getJob().grade

  local foundVehicle = false
  for i=1, #Config.PoliceStations[station].Vehicles, 1 do
    local vehicle = Config.PoliceStations[station].Vehicles[i]
    if vehicle.model == model and grade >= vehicle.grade then
      foundVehicle = true
      break
    end
  end

  if foundVehicle then
    TriggerClientEvent('esx_policejob:spawnVehicle', source, model, station)
    cb(true)
  else
    cb(false)
  end
end)
