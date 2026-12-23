package com.eweb.gus.controls
{
   import com.eweb.gus.datas.Config;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.datas.JLevelEnemyDatas;
   import com.eweb.gus.datas.JLineupDatas;
   import com.eweb.gus.datas.Level;
   import com.eweb.gus.datas.levels.Easy;
   import com.eweb.gus.datas.levels.Hard;
   import com.eweb.gus.datas.levels.Normal;
   import com.eweb.gus.supers.Goods;
   import com.eweb.gus.supers.Skill;
   import com.eweb.gus.supers.moves.criters.ais.Allied;
   import com.eweb.gus.supers.moves.criters.ais.Enemy;
   import com.eweb.gus.types.TypeAttack;
   import com.eweb.gus.uis.UIPASS;
   import com.eweb.gus.uis.uipanels.UI_INFO;
   import gs.TweenLite;
   import universals.gus.ControlTime;
   
   public class ControlLevel
   {
      
      private static var _levelinfo:Level = new Easy();
      
      private static var _passlock:Boolean = false;
      
      private static var _isLoadGoods:Boolean = false;
      
      public static var _cdManage:Object;
      
      private static var _hasEnemy:Boolean;
      
      private static var _loadEnemyTime:Number = 20;
      
      private static var _loadEnemyTimeTotal:Number = 120;
      
      private static var _loadEnemyTotal:Number = 0;
      
      private static var _isTimer:int;
      
      private static var _datasEnemy:Array;
      
      private static const MMS:int = 24;
      
      private static var _infiniteEnemyCount:int = 0;
      
      private static var _infiniteEnemyTimer:int = 0;
      
      private static var _infiniteEnemyIce:int = 0;
      
      private static var _infiniteEnemyLevel:int = 1;
      
      public static var checkCreate:Boolean;
      
      public static var addAllienWaitList:Array = [];
       
      
      public function ControlLevel()
      {
         super();
      }
      
      public static function updateEvent() : void
      {
         loadEnemyEvent();
         loadBlockEvent();
      }
      
      public static function addCD(param1:String, param2:*) : void
      {
         _cdManage[param1] = param2;
      }
      
      private static function loadEnemyEvent() : void
      {
         if(checkCreate)
         {
            return;
         }
         if(Enemy.manage.rawItem.length > 34)
         {
            return;
         }
         _isTimer = Math.floor(_loadEnemyTotal / MMS);
         if(!_datasEnemy)
         {
            _datasEnemy = JLevelEnemyDatas.cloneData("Level_Enemy_" + Data.level);
         }
         if(!_datasEnemy.length)
         {
            return;
         }
         var _loc1_:Array = _datasEnemy[0];
         var _loc2_:Array = _loc1_[0];
         if(_loc2_[1] == -1)
         {
            infiniteEnemy(_loc1_[1]);
         }
         else if(_isTimer >= _loc2_[0] && _isTimer <= _loc2_[1] - 1)
         {
            if(_loc1_.length != 1)
            {
               if(_loadEnemyTotal % Math.max(1,int(MMS * _loc1_[1] * 1.35)) == 0)
               {
                  CreateEnemys(_loc1_[2]);
               }
               if(_loc1_[3])
               {
                  specialCreateEnemy(_loc1_[3]);
               }
            }
         }
         else
         {
            if(_datasEnemy.length)
            {
               ControlSound.addSound("SFX_僵尸出现" + int(Math.random() * 4 + 1));
            }
            _datasEnemy.splice(0,1);
            loadEnemyEvent();
         }
         ++_loadEnemyTotal;
      }
      
      private static function infiniteEnemy(param1:Array) : void
      {
         var _loc2_:Array = param1[_infiniteEnemyCount];
         var _loc3_:Array = _loc2_[0];
         if(!_infiniteEnemyIce)
         {
            _infiniteEnemyIce = _loc3_[0] * 24;
         }
         _infiniteEnemyTimer = _infiniteEnemyIce / MMS;
         if(_infiniteEnemyTimer >= _loc3_[0] && _infiniteEnemyTimer <= _loc3_[1] - 1)
         {
            if(_loc2_.length != 1)
            {
               if(_loadEnemyTotal % Math.max(1,int(MMS * _loc2_[1])) == 0)
               {
                  CreateEnemys(_loc2_[2],Level.isWinter() ? Math.min(2,_infiniteEnemyLevel) : _infiniteEnemyLevel);
               }
               if(_loc2_[3])
               {
                  specialCreateEnemy(_loc2_[3]);
               }
            }
         }
         else
         {
            ++_infiniteEnemyCount;
            if(_infiniteEnemyCount >= param1.length)
            {
               _infiniteEnemyCount = 0;
               _infiniteEnemyTimer = 0;
               _infiniteEnemyIce = 0;
               ++_infiniteEnemyLevel;
            }
            infiniteEnemy(param1);
         }
         ++_infiniteEnemyIce;
      }
      
      private static function specialCreateEnemy(param1:Array) : void
      {
         if(param1[0] is Array)
         {
            if(_isTimer >= param1[0][0] && _isTimer <= param1[0][1])
            {
               if(_loadEnemyTotal % int(MMS * param1[0][2]) == 0)
               {
                  CreateEnemys(param1[1]);
               }
            }
         }
         else if(_loadEnemyTotal / MMS == param1[0])
         {
            CreateEnemys(param1[1]);
         }
      }
      
      private static var _extraZombieAcc:Number = 0;

      public static function CreateEnemys(param1:Array, param2:int = 1) : void
      {
         var j:int = 0;
         var k:int = 0;
         var s:int = 0;
         var valueData:Array = param1;
         var levle:int = param2;
         var temp_createEnemy:Function = function(param1:int):*
         {
            var zName:String = param1 == 5 && Math.random() < 0.4 ? "Zombie_7" : "Zombie_" + param1;
            var spawnY:Number = Level.isWinter() ? (270 + Math.random() * 58) : (264 + Math.random() * 70);
            var fastChance:Number = 0;
            if(Level.isWinter())
            {
               if(Data.level == 9)
               {
                  fastChance = _isTimer < 180 ? 0 : (_isTimer < 360 ? 0.1 : (_isTimer < 540 && _infiniteEnemyLevel <= 1 ? 0.15 : 0.2));
               }
               else if(Data.level == 10)
               {
                  fastChance = _isTimer < 360 ? 1 : 0.2;
               }
               else if(Data.level == 11)
               {
                  fastChance = _isTimer < 120 ? 0 : (_isTimer < 180 ? 0.5 : (_isTimer < 240 ? 0 : (_isTimer < 300 ? 1 : (_isTimer < 425 ? 0 : 1))));
               }
               else
               {
                  fastChance = _isTimer < 60 ? 0.5 : (_isTimer < 300 ? 0.15 : (_isTimer < 360 ? 1 : (_isTimer < 425 ? 0.15 : 1)));
               }
            }
            else
            {
               fastChance = Level.hasAddedContent() ? (Data.level == 5 ? 0.05 : (Data.level == 6 ? 0.1 : (Data.level == 7 ? 0.15 : (Data.level == 8 ? 0.2 : 0)))) : 0;
            }
            Create.CEnemy([zName,"Person",780 + Math.random() * 25,spawnY,0,-1,""],fastChance > 0 && Math.random() < fastChance);
         };
         var i:int = 0;
         while(i < valueData.length)
         {
            if(valueData[i] is Array)
            {
               j = 0;
               while(j < valueData[i][1])
               {
                  k = 0;
                  while(k < levle)
                  {
                     temp_createEnemy(valueData[i][0]);
                     k++;
                  }
                  j++;
               }
            }
            else
            {
               s = 0;
               while(s < levle)
               {
                  temp_createEnemy(valueData[i]);
                  s++;
               }
            }
            i++;
         }
      }
      
      public static function CreateEnemysFast(param1:Array, param2:int = 1, param3:Number = -1) : void
      {
         var j:int = 0;
         var k:int = 0;
         var s:int = 0;
         var valueData:Array = param1;
         var levle:int = param2;
         var fastRateOverride:Number = param3;
         var temp_createEnemy:Function = function(param1:int):*
         {
            var zName:String = param1 == 5 && Math.random() < 0.4 ? "Zombie_7" : "Zombie_" + param1;
            var spawnY:Number = Level.isWinter() ? (270 + Math.random() * 58) : (264 + Math.random() * 70);
            var fastRate:Number = !Level.hasAddedContent() ? 0 : (fastRateOverride >= 0 ? fastRateOverride : (Data.level <= 1 ? 0 : (Data.level == 2 ? 0.4 : (Data.level <= 7 ? 0.6 : (Data.level <= 9 ? 0.7 : (Data.level == 10 ? 0.75 : (Data.level == 11 ? 0.85 : 0.9)))))));
            Create.CEnemy([zName,"Person",680 + Math.random() * 25,spawnY,0,-1,""],fastRate > 0 && Math.random() < fastRate);
         };
         var i:int = 0;
         while(i < valueData.length)
         {
            if(valueData[i] is Array)
            {
               j = 0;
               while(j < valueData[i][1])
               {
                  k = 0;
                  while(k < levle)
                  {
                     temp_createEnemy(valueData[i][0]);
                     k++;
                  }
                  j++;
               }
            }
            else
            {
               s = 0;
               while(s < levle)
               {
                  temp_createEnemy(valueData[i]);
                  s++;
               }
            }
            i++;
         }
      }
      
      public static function deleteEnemyData() : void
      {
         _hasEnemy = false;
         _loadEnemyTime = 20;
         _loadEnemyTimeTotal = 120;
         _loadEnemyTotal = 0;
         _isTimer = 0;
         _datasEnemy = null;
         _infiniteEnemyCount = 0;
         _infiniteEnemyTimer = 0;
         _infiniteEnemyIce = 0;
         _infiniteEnemyLevel = 1;
         _extraZombieAcc = 0;
      }
      
      private static function loadBlockEvent() : void
      {
         var _loc1_:Array = null;
         if(!_isLoadGoods)
         {
            _isLoadGoods = true;
            if(null != _levelinfo)
            {
               _loc1_ = _levelinfo.getBlock(Data.level);
               while(_loc1_ != null && _loc1_.length > 0)
               {
                  Create.CGoods(_loc1_.shift());
               }
            }
         }
      }
      
      private static function clearAction(param1:Array) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Number = NaN;
         var _loc4_:Array;
         _loc3_ = (_loc4_ = ControlStaticFunction.getEnemy([Enemy])).length - 1;
         while(_loc3_ >= 0)
         {
            _loc4_[_loc3_] = (_loc4_[_loc3_] as Enemy).getName();
            _loc3_--;
         }
         _loc3_ = param1.length - 1;
         while(_loc3_ >= 0)
         {
            _loc2_ = param1[_loc3_];
            switch(_loc2_[6])
            {
               case "clear":
                  if(_loc4_.indexOf(_loc2_[0]) != -1)
                  {
                     _loc2_.splice(_loc3_,1);
                  }
                  break;
               case "delete":
                  _loc2_.splice(_loc3_,1);
                  break;
            }
            _loc3_--;
         }
         _loadEnemyTotal = 1;
         _isTimer = 0;
         _datasEnemy = [];
      }
      
      public static function setGameData(param1:String, param2:Boolean = true) : void
      {
         _cdManage = new Object();
         switch(param1)
         {
            case Config.DIFFICULTY_EASY:
               _levelinfo = new Easy();
               break;
            case Config.DIFFICULTY_NORMAL:
               _levelinfo = new Normal();
               break;
            case Config.DIFFICULTY_HARD:
               _levelinfo = new Hard();
         }
      }
      
      public static function winAction() : void
      {
         var temp_arr:Array;
         var temp_type:TypeAttack;
         var i:int;
         if(Data.level == 0)
         {
            return;
         }
         checkCreate = true;
         temp_arr = Enemy.manage.item;
         temp_type = new TypeAttack();
         temp_type.attack_hp = 10000;
         i = int(temp_arr.length - 1);
         while(i >= 0)
         {
            temp_arr[i].beBeaten(temp_type);
            i--;
         }
         new CountTime(1500,function():*
         {
            if(!_passlock)
            {
               checkCreate = false;
               _passlock = true;
               if(Data.level == Data.level_max || Data.level == Level.getLastLevel())
               {
                  TweenLite.delayedCall(1,passAction,["complete"]);
               }
               else
               {
                  TweenLite.delayedCall(1,passAction,["win"]);
               }
            }
         });
      }
      
      public static function loseAction() : void
      {
         var i:int;
         checkCreate = true;
         var temp_arr:Array = Allied.manage.item;
         var temp_type:TypeAttack = new TypeAttack();
         temp_type.attack_hp = 10000;
         i = int(temp_arr.length - 1);
         while(i >= 0)
         {
            temp_arr[i].beBeaten(temp_type);
            i--;
         }
         new CountTime(1500,function():*
         {
            if(!_passlock)
            {
               _passlock = true;
               TweenLite.delayedCall(1,passAction,["lose"]);
               checkCreate = false;
            }
         });
      }
      
      private static function passAction(param1:String) : void
      {
         Config.stage.frameRate = Config.frameRate;
         Config.document.addChild(new UIPASS(param1));
      }
      
      public static function addAllied(param1:Number, param2:Function, param3:Boolean = true) : void
      {
         var _loc4_:String = null;
         var _loc5_:ControlTime = null;
         var _loc6_:Number = NaN;
         if(UI_INFO.value.onCBulid.indexOf(param1) == -1)
         {
            return;
         }
         _loc4_ = Level.getEnemyName(param1);
         if(isUniqueUnitBlocked(_loc4_))
         {
            return;
         }
         if(param3)
         {
            if(Level.getEnemyMoney(param1) > Data.gameInfo.money.getValue())
            {
               return;
            }
            if(Data.gameInfo.people.getUnuse() < Level.getEnemyPeople(param1))
            {
               return;
            }
         }
         if(param3)
         {
            Data.gameInfo.people.add(Level.getEnemyPeople(param1));
            Data.gameInfo.money.add(Level.getEnemyMoney(param1) * -1);
         }
         if(_cdManage[_loc4_] == null || Boolean(_cdManage[_loc4_].isDelete()))
         {
            (_loc5_ = new ControlTime(Config.frameRate,true)).setTime2(Level.getEnemyCD(param1));
            _loc5_.addFunction(0,_loc5_.deleteMe,false);
            _cdManage[_loc4_] = _loc5_;
            if(_loc4_ == "Enemy_4" || _loc4_ == "Enemy_6" || _loc4_ == "Enemy_15")
            {
               Goods.triggerFactoryEffect("_Goods_3",Level.getEnemyCD(param1));
            }
            else if(_loc4_ == "Enemy_3" || _loc4_ == "Enemy_5" || _loc4_ == "Enemy_7" || _loc4_ == "Enemy_14")
            {
               Goods.triggerFactoryEffect("_Goods_2",Level.getEnemyCD(param1));
            }
            else if(_loc4_ == "Enemy_8" || _loc4_ == "Enemy_1" || _loc4_ == "Enemy_2")
            {
               Goods.triggerFactoryEffect("_Goods_1",Level.getEnemyCD(param1));
            }
            else if(_loc4_ == "Enemy_10" || _loc4_ == "Enemy_11" || _loc4_ == "Enemy_12" || _loc4_ == "Enemy_13")
            {
               Goods.triggerFactoryEffect("_Goods_7",Level.getEnemyCD(param1));
            }
            Create.CAllied([_loc4_,"Person",-50,Level.isWinter() ? (272 + Math.random() * 54) : (270 + Math.random() * 60),0,1,""]);
            param2("select_" + param1,Level.getEnemyCD(param1));
         }
         else
         {
            addAllienWaitList.push([param1,param2]);
            UI_INFO.value.JNumNSelect(param1);
         }
      }
      
      public static function armySOS(param1:int) : void
      {
         var _loc3_:Array = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc2_:Array = JLineupDatas["_JENEMY_" + param1];
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            _loc5_ = Math.max(58,82 + Math.round(_loc3_[1] * 0.2));
            _loc6_ = Math.max(278,Math.min(324,290 + _loc3_[2]));
            Create.CAllied([_loc3_[0],"Person",_loc5_,_loc6_,0,1,""],true);
            _loc4_++;
         }
         ControlSound.addSound("SFX_队列脚步");
      }
      
      public static function addAlliedItem(param1:Number, param2:Function) : void
      {
         var _loc3_:Array = null;
         var _loc4_:Number = NaN;
         switch(param1)
         {
            case 1:
               _loc3_ = [8,1,2];
               break;
            case 2:
               _loc3_ = [3,5,7];
               break;
            default:
               _loc3_ = [4,6];
         }
         for each(_loc4_ in _loc3_)
         {
            addAllied(_loc4_,param2);
         }
      }
      
      public static function addSkill(param1:Number, param2:Function) : void
      {
         var _loc3_:String = null;
         var _loc4_:ControlTime = null;
         var _loc5_:Number = NaN;
         if(Level.getSkillXP(param1) <= Data.gameInfo.xp.getValue())
         {
            _loc3_ = "skill_" + param1;
            if(_cdManage[_loc3_] == null || Boolean(_cdManage[_loc3_].isDelete()))
            {
               (_loc4_ = new ControlTime(Config.frameRate,true)).setTime2(Level.getSkillCD(param1));
               _loc4_.addFunction(0,_loc4_.deleteMe,false);
               _cdManage[_loc3_] = _loc4_;
               Data.gameInfo.xp.add(Level.getSkillXP(param1) * -1);
               if(param1 == Level.MINE_SURGE_SKILL)
               {
                  Goods.surgeMines();
               }
               else
               {
                  setSkill(param1);
               }
               Goods.triggerFactoryEffect("_Goods_4",Math.min(6,Level.getSkillCD(param1)));
               param2(_loc3_,Level.getSkillCD(param1));
            }
         }
      }
      
      public static function isCanUSE(param1:Number) : Boolean
      {
         var _loc2_:* = false;
         var _loc3_:String = "skill_" + param1;
         _loc2_ = Level.getSkillXP(param1) <= Data.gameInfo.xp.getValue();
         return _loc2_ && (_cdManage == null || _cdManage[_loc3_] == null || Boolean(_cdManage[_loc3_].isDelete()));
      }
      
      public static function startUnitCooldown(param1:Number) : void
      {
         var uName:String = Level.getEnemyName(param1);
         if(_cdManage == null)
         {
            return;
         }
         var ct:ControlTime = new ControlTime(Config.frameRate,true);
         ct.setTime2(Level.getEnemyCD(param1));
         ct.addFunction(0,ct.deleteMe,false);
         _cdManage[uName] = ct;
         if(UI_INFO.value != null)
         {
            UI_INFO.value.addCDView("select_" + param1,Level.getEnemyCD(param1));
         }
      }
      
      private static function isUniqueUnitBlocked(param1:String) : Boolean
      {
         var u:Allied = null;
         var list:Array = null;
         var i:int = 0;
         if(param1 != "Enemy_12" && param1 != "Enemy_13" && param1 != "Enemy_15")
         {
            return false;
         }
         if(_cdManage != null && _cdManage[param1] != null && !Boolean(_cdManage[param1].isDelete()))
         {
            return true;
         }
         list = Allied.manage.rawItem;
         i = 0;
         while(i < list.length)
         {
            u = list[i] as Allied;
            if(u != null && !u.isDead() && u.getName() == param1)
            {
               return true;
            }
            i++;
         }
         return false;
      }
      
      public static function isCanCreate(param1:Number) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:String = Level.getEnemyName(param1);
         if(isUniqueUnitBlocked(_loc3_))
         {
            return false;
         }
         if(UI_INFO.value.onCBulid.indexOf(param1) != -1)
         {
            if(Level.getEnemyMoney(param1) <= Data.gameInfo.money.getValue())
            {
               if(Data.gameInfo.people.getUnuse() >= Level.getEnemyPeople(param1))
               {
                  _loc2_ = true;
               }
            }
         }
         return _loc2_;
      }
      
      private static function setSkill(param1:Number) : void
      {
         var _loc2_:Skill = null;
         var _loc3_:Array = Skill.manage.item;
         while(_loc3_.length > 0)
         {
            _loc2_ = _loc3_.shift();
            if(_loc2_.isFinished())
            {
               break;
            }
            _loc2_ = null;
         }
         if(_loc2_ == null)
         {
            _loc2_ = new Skill();
         }
         _loc2_.setSkill(param1);
      }
      
      public static function setKill(param1:String, param2:String) : void
      {
         if(Data.gameInfo.gameDie[param2] == null)
         {
            Data.gameInfo.gameDie[param2] = 1;
         }
         else
         {
            ++Data.gameInfo.gameDie[param2];
         }
         if(Data.kill[param1] == null)
         {
            Data.kill[param1] = 1;
         }
         else
         {
            ++Data.kill[param1];
         }
         var tallyKey:String = param2 == "Zombie_7" ? "Zombie_5" : param2;
         if(Data.kill_level[tallyKey] == null)
         {
            Data.kill_level[tallyKey] = 1;
         }
         else
         {
            ++Data.kill_level[tallyKey];
         }
         setMedal();
      }
      
      public static function setCreate(param1:String) : void
      {
         if(Data.create[param1] == null)
         {
            Data.create[param1] = 1;
         }
         else
         {
            ++Data.create[param1];
         }
      }
      
      public static function setMedal(param1:Boolean = false, param2:Boolean = false) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:String = null;
         if(param1)
         {
            switch(Data.gameDifficulty)
            {
               case "easy":
               case "normal":
               case "hard":
            }
         }
         if(param2)
         {
            if(Data.gameInfo.gameTime.getSecond() >= 600)
            {
               medalAction(12);
            }
         }
         if(!param1 && !param2)
         {
            _loc3_ = 0;
            _loc4_ = 0;
            for(_loc5_ in Data.kill)
            {
               _loc3_ += Data.kill[_loc5_];
               if(_loc5_.indexOf("Build") != -1)
               {
                  _loc4_ += Data.kill[_loc5_];
               }
            }
            switch(true)
            {
               case _loc3_ >= 2000:
                  medalAction(3);
               case _loc3_ >= 500:
                  medalAction(2);
               case _loc3_ >= 1:
                  medalAction(1);
            }
            switch(true)
            {
               case _loc4_ >= 2000:
                  medalAction(11);
               case _loc4_ >= 200:
                  medalAction(10);
            }
         }
      }
      
      public static function medalAction(param1:Number) : Boolean
      {
         var _loc2_:Boolean = false;
         if(Data.medal["_" + param1] != true)
         {
            Data.medal["_" + param1] = true;
            if(Data.cont_ui)
            {
               ControlEffect.addEffect("ModelEffect",380,285,0,1,0,Data.cont_ui)["mc"].gotoAndStop(param1);
            }
            else
            {
               ControlEffect.addEffect("ModelEffect",380,285,0,1,0,Config.document)["mc"].gotoAndStop(param1);
            }
         }
         return _loc2_;
      }
      
      public static function getLevelInfo() : Level
      {
         return _levelinfo;
      }
      
      public static function deleteMe() : void
      {
         _passlock = false;
         _levelinfo = null;
         _cdManage = null;
         _isLoadGoods = false;
      }
   }
}
