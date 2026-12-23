# Robots vs Zombies — Pre-Rebalance Baseline Snapshot

Recorded directly from `mod/scripts/` prior to the strategy/resource rebalance so every balance parameter can be reverted verbatim.

## 1. Economy, Levels, Mines & Skills (`Level.as`, `Goods.as`, `Enemy.as`, `ControlLevel.as`, `SuperObject.as`)

### levelinfo (`[lvl, map, music, popCap, initMoney, minePayout, addMoneyTime]`)
```actionscript
protected static const levelinfo:Array = [[0,"Level_b1","SFX_开始背景",99,100,20,4],[1,"Level_b1","SFX_开始背景",99,1000,50,4],[2,"Level_b1","SFX_开始背景",99,800,50,4],[3,"Level_b1","SFX_开始背景",99,700,50,4],[4,"Level_b1","SFX_开始背景",99,600,50,4],[5,"Level_b1","SFX_开始背景",99,500,50,4],[6,"Level_b1","SFX_开始背景",99,400,50,4],[7,"Level_b1","SFX_开始背景",99,300,50,4],[8,"Level_b1","SFX_开始背景",99,200,50,4],[9,"Level_b1","SFX_开始背景",99,50,50,4]];
```

### enemyInfo (`[id, name, cost, cdFrames, pop]`)
```actionscript
protected static const enemyInfo:Array = [[1,"Enemy_1",80,35,1],[2,"Enemy_2",100,45,2],[3,"Enemy_3",150,35 * 2,2],[4,"Enemy_4",250,35 * 8,4],[5,"Enemy_5",180,35 * 4,2],[6,"Enemy_6",300,35 * 10,5],[7,"Enemy_7",220,35 * 5,3],[8,"Enemy_8",50,18,1],[9,"Enemy_9",0,15,1],[10,"Enemy_10",200,35 * 30,1],[11,"Enemy_11",450,35 * 40,1],[12,"Enemy_12",250,35 * 20,1],[13,"Enemy_13",550,35 * 60,6],[14,"Enemy_14",350,35 * 8,3],[15,"Enemy_15",450,35 * 10 * 5,5]];
```

### buildInfo
```actionscript
protected static const buildInfo:Array = [[0,["Goods_1","Goods",238,493,0,1]],[1000,["Goods_2","Goods",238,493,0,1]],[1500,["Goods_3","Goods",154,182,0,1]],[400,["Goods_4","Goods",197,92,0,1]],[550,["BuildGun_1","BuildGun",34,376,376 - 274,1]],[300,["BuildGun_2","BuildGun",158,382 - 1,1,1]],[1250,["Goods_7","Goods",575,461,0,1]]];
```

### mineInfo (`[id, cost, payoutMul]`)
```actionscript
protected static const mineInfo:Array = [[1,500,1],[2,500,1],[3,500,1],[4,500,1],[5,1000,2]];
```

### skillInfo (`[id, name, xpCost, cdFrames]`)
```actionscript
protected static const skillInfo:Array = [[1,"skill_1",20,24 * 20],[2,"skill_2",40,24 * 35],[3,"skill_3",60,24 * 45],[4,"skill_4",300,24 * 60],[5,"skill_5",50,Math.round(24 * 45 * 1.1)]];
```

### enemyXPObject
```actionscript
public static const enemyXPObject:Object = {
         "Zombie_1":1,
         "Zombie_2":2,
         "Zombie_3":3,
         "Zombie_4":5,
         "Zombie_5":4,
         "Zombie_6":10,
         "Zombie_7":4
      };
```

### assassinWeights
```actionscript
protected static const assassinWeights:Object = {
         "Zombie_1":1,
         "Zombie_2":1,
         "Zombie_3":2,
         "Zombie_5":1,
         "Zombie_7":1,
         "Zombie_4":4
      };
```

### Runtime Balance Constants
- `Goods.as`: `mineTimer = 120` frames (`5.0s` at 24fps); `SURGE_PAYOUTS = 2`; `onMineClick()` turbo disabled (`return;`).
- `Enemy.as`: Normal kill XP = `_health.experience * 2`; Boss kill XP = `_health.experience * 10`; `Zombie_7` dive-bomb = 1/3 chance at `<= 35px`, `20` dmg in `45px` AoE.
- `SuperObject.as`: `Zombie_5` level HP scaling: if `Data.level >= 4`, `_health.hp += 5 * (Data.level - 3)`.
- `ControlLevel.as`: Max simultaneous road zombies cap = `Enemy.manage.item.length > 50`; `_extraZombieAcc += 0.05` (+5% extra spawn); spawn interval multiplier = `1.0` (`MMS * _loc1_[1]`); `40%` of `Zombie_5` spawns convert to `Zombie_7`.

## 2. Unit Stats Baseline (`DesignInfoAttribute.as`, `Level.as`)

| ID | Name | Cost | CD (frames) | Pop | HP | Range (`lookfar`) | Speed | `findState` |
|---|---|---:|---|---:|---:|---:|---:|---|
| `Enemy_1` | Machine Gunner | 80 | `35` | 1 | 8 | 150 | 1.6 | `["stand","fly","walk"]` |
| `Enemy_2` | Shield Soldier | 100 | `45` | 2 | 25 | 100 | 1 | `["stand","fly","walk"]` |
| `Enemy_3` | Goliath | 150 | `35 * 2` | 2 | 50 | 150 | 1.79 | `["stand","fly","walk"]` |
| `Enemy_4` | Missile Vehicle | 250 | `35 * 8` | 4 | 30 | 200 | 1.45 | `["stand","fly","walk"]` |
| `Enemy_5` | Anti-air Infantry | 180 | `35 * 4` | 2 | 10 | 300 | 1 | `["stand","fly","walk"]` |
| `Enemy_6` | Tank | 300 | `35 * 10` | 5 | 60 | 150 | 1.35 | `["stand","walk"]` |
| `Enemy_7` | Mortar Soldier | 220 | `35 * 5` | 3 | 8 | 270 | 0.8 | `["stand","walk"]` |
| `Enemy_8` | Blade Soldier | 50 | `18` | 1 | 45 | 20 | 2.5 | `["stand","walk"]` |
| `Enemy_10` | Suicide Bomber | 200 | `35 * 30` | 1 | 45 | 20 | 2.5 | `["stand","walk"]` |
| `Enemy_11` | Super Charger | 450 | `35 * 40` | 1 | 15 | 150 | 1.6 | `["stand","fly","walk"]` |
| `Enemy_12` | Assassin | 250 | `35 * 20` | 1 | 15 | 20 | 3 | `["stand","walk"]` |
| `Enemy_13` | Mobile Fortress | 550 | `35 * 60` | 6 | 120 | 150 | 1.35 | `["stand","walk"]` |
| `Enemy_14` | Axe Vanguard | 350 | `35 * 8` | 3 | 70 | 28 | 1.4 | `["stand","walk"]` |
| `Enemy_15` | Vehicle Platoon | 450 | `35 * 10 * 5` | 5 | 55 | 125 | 1.95 | `["stand","fly","walk"]` |
| `Zombie_1` | Zombie_1 | - | `-` | - | 10 | 20 | 0.5 | `["stand","walk"]` |
| `Zombie_2` | Zombie_2 | - | `-` | - | 15 | 20 | 0.6 | `["stand","walk"]` |
| `Zombie_3` | Zombie_3 | - | `-` | - | 50 | 20 | 0.85 | `["stand","walk"]` |
| `Zombie_4` | Zombie_4 | - | `-` | - | 300 | 20 | 0.9 | `["stand","walk"]` |
| `Zombie_5` | Zombie_5 | - | `-` | - | 40 | 20 | 0.55 | `["stand","walk"]` |
| `Zombie_7` | Zombie_7 | - | `-` | - | 35 | 20 | 0.75 | `["stand","walk"]` |
| `Zombie_6` | Zombie_6 | - | `-` | - | 6000 | 200 | 0.2 | `["stand","walk"]` |

## 3. Exact Attack Damage (`DesignInfoAttack.as`)

- **`Enemy_1`**: `50 * Data.enemyInfo.getAttackMul(); 0.525 * Data.enemyInfo.getAttackMul(); 8 * Data.enemyInfo.getAttackMul()`
- **`Enemy_2`**: `1.5 * Data.enemyInfo.getAttackMul(); 8 * Data.enemyInfo.getAttackMul()`
- **`Enemy_3`**: `1.2 * Data.enemyInfo.getAttackMul(); 8 * Data.enemyInfo.getAttackMul()`
- **`Enemy_4`**: `3 * Data.enemyInfo.getAttackMul(); 1.1 * Data.enemyInfo.getAttackMul()`
- **`Enemy_5`**: `100 * Data.enemyInfo.getAttackMul()`
- **`Enemy_6`**: `3 * Data.enemyInfo.getAttackMul(); 50 * Data.enemyInfo.getAttackMul()`
- **`Enemy_7`**: `4 * Data.enemyInfo.getAttackMul()`
- **`Enemy_8`**: `0.5 * 0.35 * Data.enemyInfo.getAttackMul()`
- **`Enemy_10`**: `delegates to `enemy_8(param1,param2)``
- **`Enemy_11`**: `delegates to `enemy_1(param1,param2)``
- **`Enemy_12`**: `delegates to `enemy_8(param1,param2)``
- **`Enemy_13`**: `0.4 * Data.enemyInfo.getAttackMul()`
- **`Enemy_14`**: `8 * Data.enemyInfo.getAttackMul()`
- **`Enemy_15`**: `delegates to `enemy_1("s_attack1",param2)``
- **`Zombie_1`**: `1 * Data.enemyInfo.getAttackMul()`
- **`Zombie_2`**: `1 * Data.enemyInfo.getAttackMul()`
- **`Zombie_3`**: `1 * Data.enemyInfo.getAttackMul()`
- **`Zombie_4`**: `8 * Data.enemyInfo.getAttackMul()`
- **`Zombie_5`**: `30 * Data.enemyInfo.getAttackMul()`
- **`Zombie_7`**: `delegates to `zombie_5(param1,param2)``
- **`Zombie_6`**: `30 * Data.enemyInfo.getAttackMul(); 15 * Data.enemyInfo.getAttackMul(); 3 * Data.enemyInfo.getAttackMul()`

## 4. Wave Opening Segments (`JLevelEnemyDatas.as` — Levels 1–8)

- **Level 1 (opening):** `[[[0,5]],[[5,23],3,[1],null],[[23,28]],[[28,46],3,[1],null],[[46,51]],[[51,75],3,[1],[60,[[2,1]]]],[[75,80]],[[80,110],3,[1],null],[[110,115]],[[115,127],2,[1],[[120,123,3],[[2,1]]]],[[127,132]],[[132,144],2,[1],null],[[144,149]],[[149,165],2,[1],null],[[165,1...`
- **Level 2 (opening):** `[[[0,5]],[[5,23],3,[1],null],[[23,28]],[[28,46],3,[1],null],[[46,51]],[[51,75],3,[1],[60,[[2,1]]]],[[75,80]],[[80,110],3,[1],null],[[110,115]],[[115,121],2,[5],[[120,123,3],[[2,1]]]],[[121,126]],[[126,138],2,[1],null],[[138,143]],[[143,159],2,[1],null],[[159,1...`
- **Level 3 (opening):** `[[[0,5]],[[5,29],3,[[1,1]],null],[[29,34]],[[34,58],3,[1],[35,[[2,1]]]],[[58,63]],[[63,93],3,[1],null],[[93,98]],[[98,128],3,[[1,2]],[[98,128,8],[[2,1]]]],[[128,133]],[[133,139],2,[5],null],[[139,144]],[[144,152],2,[3],[[144,152,4],[[2,1]]]],[[152,157]],[[157,...`
- **Level 4 (opening):** `[[[0,5]],[[5,29],3,[[1,2]],[[12,24,12],[[2,1]]]],[[29,34]],[[34,58],3,[[1,1]],null],[[58,63]],[[63,93],3,[1],[[63,93,12],[[2,1]]]],[[93,98]],[[98,128],3,[[1,2]],[[98,128,10],[[2,1]]]],[[128,133]],[[133,139],2,[5],[[133,139,3],[[2,2]]]],[[139,144]],[[144,152],2...`
- **Level 5 (opening):** `[[[0,5]],[[5,35],3,[1],[10,[[3,1]]]],[[35,40]],[[40,70],3,[[1,2]],[[40,70,10],[[2,1]]]],[[70,75]],[[75,111],3,[1],[[75,111,10],[[2,1],[3,1]]]],[[111,116]],[[116,146],3,[[1,3]],[[116,146,8],[[2,1]]]],[[146,151]],[[151,161],2,[5],[[151,161,3],[[2,2]]]],[[161,166...`
- **Level 6 (opening):** `[[[0,5]],[[5,35],3,[[1,1]],[[5,30,10],[[2,1]]]],[[35,40]],[[40,70],3,[[1,1]],null],[[70,75]],[[75,111],3,[[1,1]],[[75,111,15],[[3,1]]]],[[111,116]],[[116,146],3,[[1,1]],null],[[146,151]],[[151,161],2,[[5,1]],[[151,161,4],[[2,1]]]],[[161,166]],[[166,180],2,[2],...`
- **Level 7 (opening):** `[[[0,5]],[[5,50],3,[1],[[5,50,10],[[2,2]]]],[[50,55]],[[55,91],3,[[1,2],[2,1]],null],[[91,96]],[[96,132],3,[1],[[96,132,10],[[3,2]]]],[[132,137]],[[137,167],3,[[3,1]],null],[[167,172]],[[172,186],2,[[5,1]],null],[[186,191]],[[191,211],2,[[2,1],[1,3]],null],[[2...`
- **Level 8 (opening):** `[[[0,5]],[[5,50],5,[[1,2]],null],[[50,55]],[[55,91],8,[[3,1]],null],[[91,96]],[[96,132],4,[1],null],[[132,137]],[[137,167],4,[[2,1],[3,1]],null],[[167,172]],[[172,190],4,[[5,2]],null],[[190,195]],[[195,215],3,[[2,1],[1,2]],[200,[[4,1]]]],[[215,220]],[[220,232]...`
