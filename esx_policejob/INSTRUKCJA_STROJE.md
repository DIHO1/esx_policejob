# Instrukcja Konfiguracji Strojów w illenium-appearance

Aby stroje policyjne działały poprawnie, musisz skopiować poniższy kod i wkleić go do pliku konfiguracyjnego `illenium-appearance`.

## Kroki:
1.  Znajdź folder zasobu `illenium-appearance` na swoim serwerze.
2.  Otwórz plik `config.lua`.
3.  Znajdź w pliku tabelę o nazwie `Config.JobOutfits`.
4.  Wklej poniższy kod do tej tabeli. Jeśli `police` już istnieje, zastąp je.

---

## Kod do skopiowania:

```lua
police = {
  label = 'Police',
  grades = {
    ['0'] = {
      label = 'Recruit',
      male = {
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
      female = {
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
      }
    },
    ['1'] = {
      label = 'Officer',
      male = {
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
      female = {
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
      }
    },
    ['2'] = {
      label = 'Sergeant',
      male = {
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
      female = {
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
      }
    },
    ['3'] = {
      label = 'Lieutenant',
      male = {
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
      female = {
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
      }
    },
    ['4'] = {
      label = 'Chief',
      male = {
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
      },
      female = {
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
```
