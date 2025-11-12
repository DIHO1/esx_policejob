Config = {}

Config.Locale = 'pl'

Config.PoliceStations = {
  LSPD = {
    Blip = {
      Pos     = vector3(460.71, -985.58, 30.72),
      Sprite  = 60,
      Display = 4,
      Scale   = 1.2,
      Colour  = 29,
      Name    = 'Posterunek Policji'
    },

    Cloakroom = {
      Pos = vector3(460.12, -999.22, 30.68)
    },

    BossMenu = {
      Pos = vector3(460.71, -985.58, 30.72)
    },

    VehicleSpawner = {
      Pos = vector3(461.00, -987.65, 25.0), -- IMPORTANT: Adjust this Z-coordinate to match your map's ground level. If vehicles spawn on the roof or underground, this value needs to be changed.
      Heading = 182.90
    },

    Vehicles = {
      {
        label = 'Police Cruiser',
        model = 'police',
        grade = 0
      },
      {
        label = 'Police Interceptor',
        model = 'police2',
        grade = 1
      },
      {
        label = 'Police Buffalo',
        model = 'police3',
        grade = 2
      },
      {
        label = 'Unmarked Cruiser',
        model = 'police4',
        grade = 3
      }
    }
  }
}

Config.PoliceJobs = {'police'}
Config.MaxInService = -1
Config.EnablePlayerManagement = true
Config.EnableArmory = true
Config.EnableFineSystem = true
