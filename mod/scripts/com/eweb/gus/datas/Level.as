package com.eweb.gus.datas
{
   import com.eweb.gus.types.TypeInfo;
   import universals.gus.ArrayObject;
   
   public class Level
   {
      
      protected static const levelinfo:Array = [[0,"Level_b1","SFX_开始背景",34,100,25,4],[1,"Level_b1","SFX_开始背景",34,900,50,4],[2,"Level_b1","SFX_开始背景",34,800,50,4],[3,"Level_b1","SFX_开始背景",40,700,50,4],[4,"Level_b1","SFX_开始背景",40,600,50,4],[5,"Level_b1","SFX_开始背景",46,500,50,4],[6,"Level_b1","SFX_开始背景",46,400,50,4],[7,"Level_b1","SFX_开始背景",52,400,50,4],[8,"Level_b1","SFX_开始背景",52,400,50,4],[9,"Level_b1","SFX_开始背景",58,450,50,4],[10,"Level_b1","SFX_开始背景",62,450,50,4],[11,"Level_b1","SFX_开始背景",66,500,50,4],[12,"Level_b1","SFX_开始背景",70,550,50,4]];
      
      protected static const origLevelinfo:Array = [[0,"Level_b1","SFX_开始背景",99,100,20,4],[1,"Level_b1","SFX_开始背景",99,1000,50,4],[2,"Level_b1","SFX_开始背景",99,800,50,4],[3,"Level_b1","SFX_开始背景",99,700,50,4],[4,"Level_b1","SFX_开始背景",99,600,50,4],[5,"Level_b1","SFX_开始背景",99,500,50,4],[6,"Level_b1","SFX_开始背景",99,400,50,4],[7,"Level_b1","SFX_开始背景",99,300,50,4],[8,"Level_b1","SFX_开始背景",99,200,50,4]];
      
      public static const WINTER_LEVEL:int = 9;
      
      protected static const enemyInfo:Array = [[1,"Enemy_1",75,48,1],[2,"Enemy_2",110,60,2],[3,"Enemy_3",175,90,2],[4,"Enemy_4",275,35 * 8,4],[5,"Enemy_5",175,35 * 4,2],[6,"Enemy_6",325,35 * 10,5],[7,"Enemy_7",200,35 * 5,3],[8,"Enemy_8",50,36,1],[9,"Enemy_9",0,15,1],[10,"Enemy_10",200,35 * 30,1],[11,"Enemy_11",450,35 * 40,1],[12,"Enemy_12",100,24 * 30,1],[13,"Enemy_13",500,35 * 60,6],[14,"Enemy_14",325,35 * 8,3],[15,"Enemy_15",350,35 * 10 * 5,5]];
      
      protected static const origEnemyInfo:Array = [[1,"Enemy_1",80,35,1],[2,"Enemy_2",100,45,2],[3,"Enemy_3",150,35 * 2,2],[4,"Enemy_4",250,35 * 8,4],[5,"Enemy_5",180,35 * 4,2],[6,"Enemy_6",300,35 * 10,5],[7,"Enemy_7",220,35 * 5,3],[8,"Enemy_8",50,18,1],[9,"Enemy_9",0,15,1]];
      
      protected static const buildInfo:Array = [[0,["Goods_1","Goods",238,493,0,1]],[1000,["Goods_2","Goods",238,493,0,1]],[1500,["Goods_3","Goods",154,182,0,1]],[400,["Goods_4","Goods",197,92,0,1]],[550,["BuildGun_1","BuildGun",34,376,376 - 274,1]],[300,["BuildGun_2","BuildGun",158,382 - 1,1,1]],[1000,["Goods_7","Goods",575,475,0,1]]];
      
      protected static const winterBuildInfo:Array = [[0,["Goods_1","Goods",68,463,0,1]],[1000,["Goods_2","Goods",248,488,0,1]],[1500,["Goods_3","Goods",122,200,0,1]],[400,["Goods_4","Goods",250,156,0,1]],[550,["BuildGun_1","BuildGun",154,344,102,1]],[300,["BuildGun_2","BuildGun",164,389,1,1]],[1000,["Goods_7","Goods",596,463,0,1]]];
      
      public static const EXPERIMENTAL_FACTORY:int = 6;
      
      protected static const viewSymbols:Object = {
         "Goods_7":"Goods_2",
         "Enemy_10":"Enemy_8",
         "Enemy_11":"Enemy_1",
         "Enemy_12":"Enemy_8",
         "Enemy_13":"Enemy_6",
         "Enemy_14":"Enemy_8",
         "Enemy_15":"Enemy_6",
         "Zombie_7":"Zombie_5",
         "Zombie_8":"Zombie_6",
         "Zombie_9":"Zombie_4",
         "Zombie_10":"Zombie_4",
         "Zombie_11":"Zombie_1"
      };
      
      protected static const assassinWeights:Object = {
         "Zombie_1":1,
         "Zombie_2":1,
         "Zombie_3":2,
         "Zombie_5":1,
         "Zombie_7":1,
         "Zombie_4":4
      };
      
      public static const ASSASSIN_BUDGET:int = 4;
      
      public static const ASSASSIN_SINGLE_TARGET_WEIGHT:int = 4;
      
      public static const ASSASSIN_TROOP:int = 12;
      
      public static const MOBILE_FORTRESS_TROOP:int = 13;
      
      protected static const mineInfo:Array = [[1,500,1],[2,500,1],[3,500,1],[4,500,1]];
      
      protected static const winterMineXY:Array = [[345,444],[449,401],[368,225],[472,186]];
      
      public static const enemyXPObject:Object = {
         "Zombie_1":1,
         "Zombie_2":4,
         "Zombie_3":4,
         "Zombie_4":8,
         "Zombie_5":6,
         "Zombie_6":10,
         "Zombie_7":6,
         "Zombie_8":0,
         "Zombie_9":0,
         "Zombie_10":0,
         "Zombie_11":3
      };
      
      public static const mineFieldMoney:int = 500;
      
      protected static const skillInfo:Array = [[1,"skill_1",30,24 * 20],[2,"skill_2",65,24 * 35],[3,"skill_3",95,24 * 45],[4,"skill_4",260,24 * 60],[5,"skill_5",65,Math.round(24 * 45 * 1.1)]];
      
      public static const MINE_SURGE_SKILL:int = 5;
      
      protected const lockenemy_0:Array = [9];
      
      protected const lockenemy_1:Array = [2,3,4,5,6,7,9];
      
      protected const lockenemy_2:Array = [3,4,5,6,7,9];
      
      protected const lockenemy_3:Array = [4,5,6,9];
      
      protected const lockenemy_4:Array = [4,6,9];
      
      protected const lockenemy_5:Array = [6,9];
      
      protected const lockenemy_6:Array = [9];
      
      protected const lockenemy_7:Array = [9];
      
      protected const lockenemy_8:Array = [9];
      
      protected const lockenemy_9:Array = [9];
      
      protected const lockenemy_10:Array = [9];
      
      protected const lockenemy_11:Array = [9];
      
      protected const lockenemy_12:Array = [9];
      
      protected var block_0:Array;
      
      protected var block_1:Array;
      
      protected var block_2:Array;
      
      protected var block_3:Array;
      
      protected var block_4:Array;
      
      protected var block_5:Array;
      
      protected var block_6:Array;
      
      protected var block_7:Array;
      
      protected var block_8:Array;
      
      protected var block_9:Array;
      
      protected var block_10:Array;
      
      protected var block_11:Array;
      
      protected var block_12:Array;
      
      protected var enemy_0:Array;
      
      protected var enemy_1:Array;
      
      protected var enemy_2:Array;
      
      protected var enemy_3:Array;
      
      protected var enemy_4:Array;
      
      protected var enemy_5:Array;
      
      protected var enemy_6:Array;
      
      protected var enemy_7:Array;
      
      protected var enemy_8:Array;
      
      protected var enemy_9:Array;
      
      protected var enemy_10:Array;
      
      protected var enemy_11:Array;
      
      protected var enemy_12:Array;
      
      public function Level()
      {
         block_0 = [["Goods_1","Goods",81,456,0,1],["Goods_5","Goods",39,376,0,1],["Goods_6","Goods",340,425,0,1]];
         block_1 = [["Goods_1","Goods",81,456,0,1],["Goods_5","Goods",39,376,0,1],["Goods_6","Goods",340,425,0,1]];
         block_2 = [["Goods_1","Goods",81,456,0,1],["Goods_5","Goods",39,376,0,1],["Goods_6","Goods",340,425,0,1]];
         block_3 = [["Goods_1","Goods",81,456,0,1],["Goods_5","Goods",39,376,0,1],["Goods_6","Goods",340,425,0,1]];
         block_4 = [["Goods_1","Goods",81,456,0,1],["Goods_5","Goods",39,376,0,1],["Goods_6","Goods",340,425,0,1]];
         block_5 = [["Goods_1","Goods",81,456,0,1],["Goods_5","Goods",39,376,0,1],["Goods_6","Goods",340,425,0,1]];
         block_6 = [["Goods_1","Goods",81,456,0,1],["Goods_5","Goods",39,376,0,1],["Goods_6","Goods",340,425,0,1]];
         block_7 = [["Goods_1","Goods",81,456,0,1],["Goods_5","Goods",39,376,0,1],["Goods_6","Goods",340,425,0,1]];
         block_8 = [["Goods_1","Goods",81,456,0,1],["Goods_5","Goods",39,376,0,1],["Goods_6","Goods",340,425,0,1]];
         block_9 = [["Goods_1","Goods",68,463,0,1],["Goods_6","Goods",345,444,0,1]];
         block_10 = [["Goods_1","Goods",68,463,0,1],["Goods_6","Goods",345,444,0,1]];
         block_11 = [["Goods_1","Goods",68,463,0,1],["Goods_6","Goods",345,444,0,1]];
         block_12 = [["Goods_1","Goods",68,463,0,1],["Goods_6","Goods",345,444,0,1]];
         super();
      }
      
      public static function isWinter() : Boolean
      {
         return Data.level >= WINTER_LEVEL;
      }
      
      public static function hasAddedContent() : Boolean
      {
         return isWinter() || isTestV();
      }
      
      public static function displayLevel() : Number
      {
         return isWinter() ? Data.level - WINTER_LEVEL + 1 : Data.level;
      }
      
      public static function isTestV() : Boolean
      {
         return Data.test_v || debugParameter("test_v") == "1";
      }
      
      public static function setTestV(param1:Boolean) : void
      {
         Data.test_v = param1;
         if(Data.shared)
         {
            Data.shared.data["test_v"] = param1;
            Data.shared.flush();
         }
      }
      
      public static function isWinterDebugUnlocked() : Boolean
      {
         var _loc1_:String = debugParameter("unlock");
         return _loc1_ == "winter" || Number(_loc1_) >= WINTER_LEVEL;
      }
      
      private static function winterDebugCash(param1:Number) : Number
      {
         var _loc2_:Number = Number(debugParameter("cash"));
         return param1 >= WINTER_LEVEL && isWinterDebugUnlocked() && _loc2_ > 0 ? _loc2_ : 0;
      }
      
      private static function debugParameter(param1:String) : String
      {
         if(null == Config.document || null == Config.document.root || null == Config.document.root.loaderInfo)
         {
            return null;
         }
         return Config.document.root.loaderInfo.parameters[param1];
      }
      
      public static function getLastLevel() : Number
      {
         return Number(levelinfo[levelinfo.length - 1][0]);
      }
      
      public static function getViewSymbol(param1:String) : String
      {
         return viewSymbols[param1] != null ? String(viewSymbols[param1]) : param1;
      }
      
      public static function getAssassinWeight(param1:String) : int
      {
         return assassinWeights[param1] != null ? int(assassinWeights[param1]) : 0;
      }
      
      public static function getMineCost(param1:int) : Number
      {
         var _loc2_:Number = ArrayObject.isIndex(mineInfo,param1,0);
         return _loc2_ == -1 ? mineFieldMoney : Number(mineInfo[_loc2_][1]);
      }
      
      public static function getMinePayoutMul(param1:int) : Number
      {
         var _loc2_:Number = ArrayObject.isIndex(mineInfo,param1,0);
         return _loc2_ == -1 ? 1 : Number(mineInfo[_loc2_][2]);
      }
      
      public static function getWinterMineXY(param1:int) : Array
      {
         return winterMineXY[param1 - 1];
      }
      
      public static function getBuildCount() : int
      {
         return buildInfo.length;
      }
      
      public static function getInfoMap(param1:Number) : String
      {
         var _loc3_:String = null;
         var _loc2_:Number = ArrayObject.isIndex(levelinfo,param1,0);
         return String(levelinfo[_loc2_][1]);
      }
      
      public static function getInfoMusic(param1:Number) : String
      {
         var _loc3_:String = null;
         var _loc2_:Number = ArrayObject.isIndex(levelinfo,param1,0);
         return String(levelinfo[_loc2_][2]);
      }
      
      public static function getInfoNextLevel(param1:Number) : Number
      {
         var _loc2_:Number = ArrayObject.isIndex(levelinfo,param1,0);
         var _loc3_:Number = param1;
         if(_loc2_ + 1 < levelinfo.length)
         {
            _loc3_ = Number(levelinfo[_loc2_ + 1][0]);
         }
         return _loc3_;
      }
      
      public static function getInfoFirstLevel() : Number
      {
         return Number(levelinfo[1][0]);
      }
      
      private static function activeLevelTable() : Array
      {
         return hasAddedContent() ? levelinfo : origLevelinfo;
      }
      
      private static function activeEnemyTable() : Array
      {
         return hasAddedContent() ? enemyInfo : origEnemyInfo;
      }
      
      public static function getInfoPeople(param1:Number) : Number
      {
         var _loc3_:Number = NaN;
         var _loc4_:Array = activeLevelTable();
         var _loc2_:Number = ArrayObject.isIndex(_loc4_,param1,0);
         return Number(_loc4_[_loc2_][3]);
      }
      
      public static function getInfoInitMoney(param1:Number) : Number
      {
         var _loc3_:Number = NaN;
         var _loc4_:Array = activeLevelTable();
         var _loc2_:Number = ArrayObject.isIndex(_loc4_,param1,0);
         return Number(_loc4_[_loc2_][4]);
      }
      
      public static function getInfoAddMoney(param1:Number) : Number
      {
         var _loc3_:Number = NaN;
         var _loc4_:Array = activeLevelTable();
         var _loc2_:Number = ArrayObject.isIndex(_loc4_,param1,0);
         return Number(_loc4_[_loc2_][5]);
      }
      
      public static function getInfoAddMoneyTime(param1:Number) : Number
      {
         var _loc3_:Number = NaN;
         var _loc2_:Number = ArrayObject.isIndex(levelinfo,param1,0);
         return Number(levelinfo[_loc2_][6]);
      }
      
      public static function getInfo(param1:Number) : TypeInfo
      {
         var _loc2_:TypeInfo = new TypeInfo();
         _loc2_.addMoney = getInfoAddMoney(param1);
         _loc2_.addMoneyTime = getInfoAddMoneyTime(param1);
         _loc2_.money.add(getInfoInitMoney(param1) + winterDebugCash(param1));
         _loc2_.people.setLimit(0,getInfoPeople(param1));
         return _loc2_;
      }
      
      public static function getBuildInfo(param1:Number) : Array
      {
         return isWinter() ? winterBuildInfo[param1] : buildInfo[param1];
      }
      
      public static function getDefaultBuildInfo(param1:Number) : Array
      {
         return buildInfo[param1];
      }
      
      public static function getEnemyName(param1:Number) : String
      {
         var _loc3_:String = null;
         var _loc2_:Number = ArrayObject.isIndex(enemyInfo,param1,0);
         return String(enemyInfo[_loc2_][1]);
      }
      
      public static function getEnemyMoney(param1:Number) : Number
      {
         var _loc3_:Number = NaN;
         var _loc4_:Array = activeEnemyTable();
         var _loc2_:Number = ArrayObject.isIndex(_loc4_,param1,0);
         return Number(_loc4_[_loc2_][2]);
      }
      
      public static function getEnemyCD(param1:Number) : Number
      {
         var _loc3_:Number = NaN;
         var _loc4_:Array = activeEnemyTable();
         var _loc2_:Number = ArrayObject.isIndex(_loc4_,param1,0);
         return Number(_loc4_[_loc2_][3]);
      }
      
      public static function getEnemyPeople(param1:Number) : Number
      {
         var _loc3_:Number = NaN;
         var _loc2_:Number = ArrayObject.isIndex(enemyInfo,param1,0);
         return Number(enemyInfo[_loc2_][4]);
      }
      
      public static function getEnemyPeopleByName(param1:String) : Number
      {
         var _loc2_:Number = ArrayObject.isIndex(enemyInfo,param1,1);
         var _loc3_:Number = 0;
         if(_loc2_ != -1)
         {
            _loc3_ = Number(enemyInfo[_loc2_][4]);
         }
         return _loc3_;
      }
      
      public static function getSkillName(param1:Number) : String
      {
         var _loc3_:String = null;
         var _loc2_:Number = ArrayObject.isIndex(skillInfo,param1,0);
         return String(skillInfo[_loc2_][1]);
      }
      
      public static function getSkillXP(param1:Number) : Number
      {
         var _loc3_:Number = NaN;
         var _loc2_:Number = ArrayObject.isIndex(skillInfo,param1,0);
         return Number(skillInfo[_loc2_][2]);
      }
      
      public static function getSkillCD(param1:Number) : Number
      {
         var _loc3_:Number = NaN;
         var _loc2_:Number = ArrayObject.isIndex(skillInfo,param1,0);
         return Number(skillInfo[_loc2_][3]);
      }
      
      public function getBlock(param1:Number) : Array
      {
         return this["block_" + param1.toString()];
      }
      
      public function getEnemy(param1:Number) : Array
      {
         return this["enemy_" + param1.toString()];
      }
      
      public function setEnemy(param1:Number, param2:Array = null) : void
      {
         this["enemy_" + param1.toString()] = param2;
      }
      
      public function getLockItem(param1:Number) : Array
      {
         return this["lockenemy_" + param1.toString()];
      }
   }
}
