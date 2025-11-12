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
      Pos = vector3(461.00, -987.65, 25.69),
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

-- Outfits will be added here
Config.Uniforms = {
  male = {
    police = {
      ['0'] = {
        label = 'Recruit',
        tshirt_1 = 15,  tshirt_2 = 0,
        torso_1 = 224, torso_2 = 0,
        decals_1 = 0, decals_2 = 0,
        arms = 41,
        pants_1 = 35, pants_2 = 0,
        shoes_1 = 25, shoes_2 = 0,
        helmet_1 = -1, helmet_2 = 0,
        chain_1 = 0, chain_2 = 0,
        ears_1 = -1, ears_2 = 0,
        mask_1 = 0, mask_2 = 0,
        bproof_1 = 0, bproof_2 = 0
      },
      ['1'] = {
        label = 'Officer',
        tshirt_1 = 15,  tshirt_2 = 0,
        torso_1 = 224, torso_2 = 1,
        decals_1 = 0, decals_2 = 0,
        arms = 41,
        pants_1 = 35, pants_2 = 0,
        shoes_1 = 25, shoes_2 = 0,
        helmet_1 = -1, helmet_2 = 0,
        chain_1 = 0, chain_2 = 0,
        ears_1 = -1, ears_2 = 0,
        mask_1 = 0, mask_2 = 0,
        bproof_1 = 0, bproof_2 = 0
      },
      ['2'] = {
        label = 'Sergeant',
        tshirt_1 = 15,  tshirt_2 = 0,
        torso_1 = 225, torso_2 = 0,
        decals_1 = 0, decals_2 = 0,
        arms = 41,
        pants_1 = 35, pants_2 = 0,
        shoes_1 = 25, shoes_2 = 0,
        helmet_1 = -1, helmet_2 = 0,
        chain_1 = 0, chain_2 = 0,
        ears_1 = -1, ears_2 = 0,
        mask_1 = 0, mask_2 = 0,
        bproof_1 = 0, bproof_2 = 0
      },
      ['3'] = {
        label = 'Lieutenant',
        tshirt_1 = 15,  tshirt_2 = 0,
        torso_1 = 225, torso_2 = 1,
        decals_1 = 0, decals_2 = 0,
        arms = 41,
        pants_1 = 35, pants_2 = 0,
        shoes_1 = 25, shoes_2 = 0,
        helmet_1 = -1, helmet_2 = 0,
        chain_1 = 0, chain_2 = 0,
        ears_1 = -1, ears_2 = 0,
        mask_1 = 0, mask_2 = 0,
        bproof_1 = 0, bproof_2 = 0
      },
      ['4'] = {
        label = 'Chief',
        tshirt_1 = 15,  tshirt_2 = 0,
        torso_1 = 226, torso_2 = 0,
        decals_1 = 0, decals_2 = 0,
        arms = 41,
        pants_1 = 35, pants_2 = 0,
        shoes_1 = 25, shoes_2 = 0,
        helmet_1 = -1, helmet_2 = 0,
        chain_1 = 0, chain_2 = 0,
        ears_1 = -1, ears_2 = 0,
        mask_1 = 0, mask_2 = 0,
        bproof_1 = 0, bproof_2 = 0
      }
    }
  },
  female = {
    police = {
      ['0'] = {
        label = 'Recruit',
        tshirt_1 = 15,  tshirt_2 = 0,
        torso_1 = 234, torso_2 = 0,
        decals_1 = 0, decals_2 = 0,
        arms = 45,
        pants_1 = 34, pants_2 = 0,
        shoes_1 = 27, shoes_2 = 0,
        helmet_1 = -1, helmet_2 = 0,
        chain_1 = 0, chain_2 = 0,
        ears_1 = -1, ears_2 = 0,
        mask_1 = 0, mask_2 = 0,
        bproof_1 = 0, bproof_2 = 0
      },
      ['1'] = {
        label = 'Officer',
        tshirt_1 = 15,  tshirt_2 = 0,
        torso_1 = 234, torso_2 = 1,
        decals_1 = 0, decals_2 = 0,
        arms = 45,
        pants_1 = 34, pants_2 = 0,
        shoes_1 = 27, shoes_2 = 0,
        helmet_1 = -1, helmet_2 = 0,
        chain_1 = 0, chain_2 = 0,
        ears_1 = -1, ears_2 = 0,
        mask_1 = 0, mask_2 = 0,
        bproof_1 = 0, bproof_2 = 0
      },
      ['2'] = {
        label = 'Sergeant',
        tshirt_1 = 15,  tshirt_2 = 0,
        torso_1 = 235, torso_2 = 0,
        decals_1 = 0, decals_2 = 0,
        arms = 45,
        pants_1 = 34, pants_2 = 0,
        shoes_1 = 27, shoes_2 = 0,
        helmet_1 = -1, helmet_2 = 0,
        chain_1 = 0, chain_2 = 0,
        ears_1 = -1, ears_2 = 0,
        mask_1 = 0, mask_2 = 0,
        bproof_1 = 0, bproof_2 = 0
      },
      ['3'] = {
        label = 'Lieutenant',
        tshirt_1 = 15,  tshirt_2 = 0,
        torso_1 = 235, torso_2 = 1,
        decals_1 = 0, decals_2 = 0,
        arms = 45,
        pants_1 = 34, pants_2 = 0,
        shoes_1 = 27, shoes_2 = 0,
        helmet_1 = -1, helmet_2 = 0,
        chain_1 = 0, chain_2 = 0,
        ears_1 = -1, ears_2 = 0,
        mask_1 = 0, mask_2 = 0,
        bproof_1 = 0, bproof_2 = 0
      },
      ['4'] = {
        label = 'Chief',
        tshirt_1 = 15,  tshirt_2 = 0,
        torso_1 = 236, torso_2 = 0,
        decals_1 = 0, decals_2 = 0,
        arms = 45,
        pants_1 = 34, pants_2 = 0,
        shoes_1 = 27, shoes_2 = 0,
        helmet_1 = -1, helmet_2 = 0,
        chain_1 = 0, chain_2 = 0,
        ears_1 = -1, ears_2 = 0,
        mask_1 = 0, mask_2 = 0,
        bproof_1 = 0, bproof_2 = 0
      }
    }
  }
}
