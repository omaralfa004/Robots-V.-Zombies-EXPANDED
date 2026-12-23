package com.eweb.gus.datas
{
   import com.eweb.gus.controls.Control;
   import com.eweb.gus.types.TypeInfo;
   import com.eweb.gus.types.TypeSkill;
   import flash.display.Sprite;
   import flash.net.SharedObject;
   
   public class Data
   {
      
      public static var isCanCalledMiniclip:Boolean = false;
      
      public static const shared:SharedObject = SharedObject.getLocal("zombie.war.gus.1743290465","/");
      
      public static var ID:Number = 0;
      
      public static var pause:Boolean = false;
      
      public static var pause_memory:Boolean = false;
      
      public static var cont:Sprite;
      
      public static var cont_move:Sprite;
      
      public static var cont_object:Sprite;
      
      public static var cont_fore1:Sprite;
      
      public static var cont_fore2:Sprite;
      
      public static var cont_ui:Sprite;
      
      public static var cont_back1:Sprite;
      
      public static var cont_back2:Sprite;
      
      public static var level:Number = 1;
      
      public static var level_lock:Number = 12;
      
      public static var test_v:Boolean = true;
      
      public static const level_max:Number = 8;
      
      public static var isHelp:int;
      
      public static var key_W_code:int = 87;
      
      public static var key_S_code:int = 83;
      
      public static var key_A_code:int = 65;
      
      public static var key_D_code:int = 68;
      
      public static var keycontrol:Control;
      
      public static var sound_volume:Number = 1;
      
      public static var music_volume:Number = 1;
      
      public static var stopsound:Boolean = false;
      
      public static var quality:String = "medium";
      
      public static var gameDifficulty:String = Config.DIFFICULTY_EASY;
      
      public static var enemyInfo:TypeSkill = new TypeSkill();
      
      public static var scoreLevelData:Object = {};
      
      public static var score:Number = 0;
      
      public static var score_total:Number = 0;
      
      public static var scoreMul:Number = 1;
      
      public static var jLevelScoreList:Array = [0,0,0,0,0,0,0,0,0,0,0,0];
      
      private static const LEVEL_COUNT:int = 12;
      
      public static var jScore:int;
      
      public static var gameInfo:TypeInfo;
      
      public static var kill:Object = {};
      
      public static var kill_level:Object;
      
      public static var create:Object = {};
      
      public static var medal:Object = {};
      
      public static var unLockLifeMode:Boolean;
      
      public static var createEnemy:int = 0;
      
      public static var createGun:int = 0;
       
      
      public function Data()
      {
         super();
      }
      
      public static function dataToShade(param1:Boolean = true) : void
      {
         shared.data.level_lock = level_lock;
         shared.data.test_v = test_v;
         shared.data.unLockLifeMode = unLockLifeMode;
         shared.data.medal = medal;
         shared.data.scoreLevelData = scoreLevelData;
         shared.data.jLevelScoreList = jLevelScoreList;
         shared.data.isHelp = isHelp;
         shared.data.createEnemy = createEnemy;
         shared.data.createGun = createGun;
         shared.data.quality = quality;
         shared.data.gameDifficulty = gameDifficulty;
         shared.flush();
      }
      
      public static function configToData() : void
      {
         key_A_code = Config.key_A_code;
         key_S_code = Config.key_S_code;
         key_D_code = Config.key_D_code;
         key_W_code = Config.key_W_code;
         music_volume = Config.music_volume;
         sound_volume = Config.sound_volume;
         quality = Config.quality;
      }
      
      public static function sharedToData() : void
      {
         var _loc1_:String = null;
         for(_loc1_ in shared.data)
         {
            if(shared.data[_loc1_] != null)
            {
               Data[_loc1_] = shared.data[_loc1_];
            }
            else
            {
               shared.data[_loc1_] = Data[_loc1_];
            }
         }
         while(jLevelScoreList.length < LEVEL_COUNT)
         {
            jLevelScoreList.push(0);
         }
         var migrated:Boolean = false;
         if(!shared.data.c1_default_migrated)
         {
            test_v = true;
            shared.data.test_v = true;
            shared.data.c1_default_migrated = true;
            migrated = true;
         }
         if(isNaN(level_lock) || level_lock < LEVEL_COUNT || shared.data.level_lock == null || Number(shared.data.level_lock) < LEVEL_COUNT)
         {
            level_lock = LEVEL_COUNT;
            shared.data.level_lock = LEVEL_COUNT;
            migrated = true;
         }
         if(migrated)
         {
            shared.flush();
         }
      }
   }
}
