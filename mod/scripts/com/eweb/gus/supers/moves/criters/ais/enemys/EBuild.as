package com.eweb.gus.supers.moves.criters.ais.enemys
{
   import com.eweb.gus.controls.ControlLevel;
   import com.eweb.gus.controls.CountTime;
   import com.eweb.gus.controls.Create;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.datas.JLevelEnemyDatas;
   import com.eweb.gus.datas.Level;
   import com.eweb.gus.supers.moves.criters.ais.Enemy;
   import com.eweb.gus.types.TypeAttack;
   import com.eweb.gus.uis.uipanels.UI_INFO;
   import flash.display.MovieClip;
   
   public class EBuild extends Enemy
   {
       
      
      private var _isTimer:int;
      
      private var _datasEnemy:Array;
      
      private var _createList:Array;
      
      private var _createCount:int;
      
      private var _checkBoss:Boolean;
      
      private var _jHp:Boolean;
      
      public function EBuild(param1:MovieClip, param2:String)
      {
         super(param1,param2);
         _walkAble = false;
         param1.scaleX = param1.scaleY = 1;
         removeShadow();
         _datasEnemy = JLevelEnemyDatas.cloneData("LEVEL_HP_ENEMY_" + Data.level);
      }
      
      override public function updateEvent() : void
      {
         super.updateEvent();
         createEnemyEvent();
      }
      
      private function createEnemyEvent() : void
      {
         if(!_createList)
         {
            return;
         }
         if(_createCount % int(24 * _createList[1]) == 0)
         {
            ControlLevel.CreateEnemysFast(_createList[2],1,_createList.length > 4 ? Number(_createList[4]) : -1);
         }
         if(_createCount / 24 > _createList[3])
         {
            _createList = null;
            _createCount = 0;
         }
         else
         {
            ++_createCount;
         }
      }
      
      override public function beBeaten(param1:TypeAttack) : void
      {
         var enemy:Array = null;
         var i:int = 0;
         var attackInfo:TypeAttack = param1;
         if(_jHp)
         {
            attackInfo.attack_hp *= JLevelEnemyDatas.reduceBuildAttack["关卡" + Data.level];
         }
         super.beBeaten(attackInfo);
         if(null != UI_INFO.value)
         {
            UI_INFO.value.setHP("hp2",Math.floor(_health.hp / _health.hp_total * 100) / 100);
         }
         if(_datasEnemy && _datasEnemy.length && _health.hp < _datasEnemy[0][0])
         {
            _createList = _datasEnemy[0];
            _createCount = 0;
            _datasEnemy.splice(0,1);
            _jHp = true;
            new CountTime(JLevelEnemyDatas.减伤时间["关卡" + Data.level] * 1000,function():*
            {
               _jHp = false;
            });
         }
         if(isDead())
         {
            deleteMe();
            ControlLevel.winAction();
         }
         if(Data.level != 8 && (!Level.isWinter() || Data.level == 10))
         {
            return;
         }
         if(_health.hp / _health.hp_total < 0.1 && !_checkBoss)
         {
            var bossName:String = Data.level == 12 ? "Zombie_8" : (Data.level == 11 ? "Zombie_10" : (Level.isWinter() ? "Zombie_9" : "Zombie_6"));
            enemy = [bossName,"Person",myX + 40,Level.isWinter() ? 304 : 320,0,-1];
            Create.CEnemy(enemy,bossName == "Zombie_9" || bossName == "Zombie_10");
            ControlLevel.getLevelInfo().setEnemy(Data.level,null);
            _checkBoss = true;
            _jHp = true;
         }
         else if(_jHp && _checkBoss)
         {
            i = 0;
            while(i < Enemy.manage.item.length)
            {
               if(Enemy.manage.item[i].getName() == "Zombie_6" || Enemy.manage.item[i].getName() == "Zombie_8" || Enemy.manage.item[i].getName() == "Zombie_9" || Enemy.manage.item[i].getName() == "Zombie_10")
               {
                  return;
               }
               i++;
            }
            _jHp = false;
         }
      }
   }
}
