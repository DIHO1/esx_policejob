ESX = nil

TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

ESX.RegisterServerCallback('esx_policejob:getPlayerData', function(source, cb)
  local xPlayer = ESX.GetPlayerFromId(source)
  local data = {
    job = xPlayer.getJob()
  }
  cb(data)
end)

ESX.RegisterServerCallback('esx_policejob:getPlayerUniform', function(source, cb)
  local xPlayer = ESX.GetPlayerFromId(source)
  local job = xPlayer.getJob().name
  local grade = tostring(xPlayer.getJob().grade)
  local gender = xPlayer.get('sex')

  if gender == 'male' then
    if Config.Uniforms.male[job] and Config.Uniforms.male[job][grade] then
      cb(Config.Uniforms.male[job][grade])
    else
      cb(nil)
    end
  else
    if Config.Uniforms.female[job] and Config.Uniforms.female[job][grade] then
      cb(Config.Uniforms.female[job][grade])
    else
      cb(nil)
    end
  end
end)

ESX.RegisterServerCallback('esx_policejob:spawnVehicle', function(source, cb, model, station)
  local xPlayer = ESX.GetPlayerFromId(source)
  local vehicle = CreateVehicle(GetHashKey(model), Config.PoliceStations[station].VehicleSpawner.Pos, Config.PoliceStations[station].VehicleSpawner.Heading, true, true)
  local plate = 'LSPD' .. math.random(100, 999)
  SetVehicleNumberPlateText(vehicle, plate)
  SetVehicleDirtLevel(vehicle, 0.0)
  cb(NetworkGetNetworkIdFromEntity(vehicle))
end)
