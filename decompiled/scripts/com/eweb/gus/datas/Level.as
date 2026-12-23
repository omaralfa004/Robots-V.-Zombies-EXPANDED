package com.eweb.gus.datas
{
   import com.eweb.gus.types.TypeInfo;
   import universals.gus.ArrayObject;
   
   public class Level
   {
      
      protected static const levelinfo:Array = [[0,"Level_b1","SFX_开始背景",99,100,20,4],[1,"Level_b1","SFX_开始背景",99,1000,50,4],[2,"Level_b1","SFX_开始背景",99,800,50,4],[3,"Level_b1","SFX_开始背景",99,700,50,4],[4,"Level_b1","SFX_开始背景",99,600,50,4],[5,"Level_b1","SFX_开始背景",99,500,50,4],[6,"Level_b1","SFX_开始背景",99,400,50,4],[7,"Level_b1","SFX_开始背景",99,300,50,4],[8,"Level_b1","SFX_开始背景",99,200,50,4]];
      
      protected static const enemyInfo:Array = [[1,"Enemy_1",80,35,1],[2,"Enemy_2",100,45,2],[3,"Enemy_3",150,35 * 2,2],[4,"Enemy_4",250,35 * 8,4],[5,"Enemy_5",180,35 * 4,2],[6,"Enemy_6",300,35 * 10,5],[7,"Enemy_7",220,35 * 5,3],[8,"Enemy_8",50,18,1],[9,"Enemy_9",0,15,1]];
      
      protected static const buildInfo:Array = [[0,["Goods_1","Goods",238,493,0,1]],[1000,["Goods_2","Goods",238,493,0,1]],[1500,["Goods_3","Goods",154,182,0,1]],[400,["Goods_4","Goods",197,92,0,1]],[550,["BuildGun_1","BuildGun",34,376,376 - 274,1]],[300,["BuildGun_2","BuildGun",158,382 - 1,1,1]]];
      
      public static const enemyXPObject:Object = {
         "Zombie_1":1,
         "Zombie_2":2,
         "Zombie_3":3,
         "Zombie_4":5,
         "Zombie_5":4,
         "Zombie_6":10
      };
      
      public static const mineFieldMoney:int = 500;
      
      protected static const skillInfo:Array = [[1,"skill_1",20,24 * 20],[2,"skill_2",40,24 * 35],[3,"skill_3",60,24 * 45],[4,"skill_4",300,24 * 60]];
       
      
      protected const lockenemy_0:Array = [9];
      
      protected const lockenemy_1:Array = [2,3,4,5,6,7,9];
      
      protected const lockenemy_2:Array = [3,4,5,6,7,9];
      
      protected const lockenemy_3:Array = [4,5,6,9];
      
      protected const lockenemy_4:Array = [4,6,9];
      
      protected const lockenemy_5:Array = [6,9];
      
      protected const lockenemy_6:Array = [9];
      
      protected const lockenemy_7:Array = [9];
      
      protected const lockenemy_8:Array = [9];
      
      protected var block_0:Array;
      
      protected var block_1:Array;
      
      protected var block_2:Array;
      
      protected var block_3:Array;
      
      protected var block_4:Array;
      
      protected var block_5:Array;
      
      protected var block_6:Array;
      
      protected var block_7:Array;
      
      protected var block_8:Array;
      
      protected var enemy_0:Array;
      
      protected var enemy_1:Array;
      
      protected var enemy_2:Array;
      
      protected var enemy_3:Array;
      
      protected var enemy_4:Array;
      
      protected var enemy_5:Array;
      
      protected var enemy_6:Array;
      
      protected var enemy_7:Array;
      
      protected var enemy_8:Array;
      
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
         super();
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
      
      public static function getInfoPeople(param1:Number) : Number
      {
         var _loc3_:Number = NaN;
         var _loc2_:Number = ArrayObject.isIndex(levelinfo,param1,0);
         return Number(levelinfo[_loc2_][3]);
      }
      
      public static function getInfoInitMoney(param1:Number) : Number
      {
         var _loc3_:Number = NaN;
         var _loc2_:Number = ArrayObject.isIndex(levelinfo,param1,0);
         return Number(levelinfo[_loc2_][4]);
      }
      
      public static function getInfoAddMoney(param1:Number) : Number
      {
         var _loc3_:Number = NaN;
         var _loc2_:Number = ArrayObject.isIndex(levelinfo,param1,0);
         return Number(levelinfo[_loc2_][5]);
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
         _loc2_.money.add(getInfoInitMoney(param1));
         _loc2_.people.setLimit(0,getInfoPeople(param1));
         return _loc2_;
      }
      
      public static function getBuildInfo(param1:Number) : Array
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
         var _loc2_:Number = ArrayObject.isIndex(enemyInfo,param1,0);
         return Number(enemyInfo[_loc2_][2]);
      }
      
      public static function getEnemyCD(param1:Number) : Number
      {
         var _loc3_:Number = NaN;
         var _loc2_:Number = ArrayObject.isIndex(enemyInfo,param1,0);
         return Number(enemyInfo[_loc2_][3]);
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
