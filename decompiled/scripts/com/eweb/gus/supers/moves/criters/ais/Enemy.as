package com.eweb.gus.supers.moves.criters.ais
{
   import com.eweb.gus.SuperObject;
   import com.eweb.gus.controls.ControlLevel;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.datas.Level;
   import com.eweb.gus.supers.moves.criters.AIControl;
   import com.eweb.gus.supers.moves.criters.Commander;
   import com.eweb.gus.supers.moves.criters.PlanControl;
   import com.eweb.gus.types.TypeAttack;
   import flash.display.MovieClip;
   import universals.gus.ControlManage;
   
   public class Enemy extends AIControl
   {
      
      public static const manage:ControlManage = new ControlManage("updateEvent");
      
      public static var isBoss:Boolean;
      
      public static var bossX:int;
       
      
      private var _getAlOff:Boolean;
      
      private var _getAlcount:int;
      
      private var _moveSpeedOff:Boolean;
      
      public function Enemy(param1:MovieClip, param2:String)
      {
         super();
         _view = param1;
         _name = param2;
         addChild(_view);
         manage.push(this);
         _enemyitem = [Allied,Commander];
         _type = "enemy";
         cacheAsBitmap = true;
         _view.cacheAsBitmap = true;
         init();
         gotoFrame("stand");
         if(_name == "Zombie_6")
         {
            _getAlOff = true;
            _moveSpeedOff = true;
            isBoss = true;
         }
         _wait = 0;
      }
      
      override public function init() : void
      {
         super.init();
         _health.experience = Level.enemyXPObject[_name];
      }
      
      override protected function addUpdate() : void
      {
         manage.push_update(this);
      }
      
      override protected function removeUpdate() : void
      {
         manage.splice_update(this);
      }
      
      override public function beBeaten(param1:TypeAttack) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:String = null;
         if(myX > 650 && !ControlLevel.checkCreate)
         {
            return;
         }
         if(null != param1.attacker && param1.attacker.scaleX == -1 && param1.attacker is PlanControl)
         {
            param1.attack_hp *= 0.5;
         }
         super.beBeaten(param1);
         if(_name == "Zombie_6")
         {
            Data.gameInfo.xp.add(_health.experience);
            if(_health.hp <= 1000)
            {
               _view.hp.jmask.scaleX = _health.hp / 1000;
            }
            else
            {
               _view.mp.jmask.scaleX = _health.hp / _health.hp_total;
            }
         }
         if(isDead())
         {
            _loc2_ = _health.experience;
            if(_name == "Zombie_6")
            {
               _view.hp.visible = false;
            }
            if(isBoss)
            {
               _loc2_ *= 10;
            }
            else
            {
               _loc2_ *= 2;
            }
            Data.gameInfo.xp.add(_loc2_);
            chuckNum("XP+" + _loc2_.toString(),3407871,8);
            if(Math.random() < 1)
            {
               giveProps();
            }
            _loc3_ = null;
            if(param1.attacker is SuperObject)
            {
               _loc3_ = (param1.attacker as SuperObject).getName();
            }
            ControlLevel.setKill(_loc3_,_name);
         }
      }
      
      override protected function addSound(param1:String) : void
      {
         if(param1 == "SFX_僵尸死亡")
         {
            param1 += int(Math.random() * 4 + 1);
         }
         super.addSound(param1);
      }
      
      override public function updateEvent() : void
      {
         super.updateEvent();
         if(!_pause)
         {
            if(_getAlOff)
            {
               getAlEnemy();
            }
         }
         if(_moveSpeedOff)
         {
            if(myX > 650)
            {
               _postVec.speedX = -2;
            }
            else
            {
               _moveSpeedOff = false;
               _postVec.speedX = 0;
            }
         }
         if(_name == "Zombie_6")
         {
            bossX = myX;
            if(_health.hp <= 1000)
            {
               if(_view.mp.jmask.scaleX > 0)
               {
                  _view.mp.jmask.scaleX -= 0.02;
               }
               else
               {
                  _view.mp.jmask.scaleX = 0;
                  _view.mp.visible = false;
               }
            }
         }
      }
      
      private function getAlEnemy() : void
      {
         if(_getAlcount / 24 % 20 == 0)
         {
            ControlLevel.armySOS(Math.round(Math.random() * 18) + 1);
         }
         ++_getAlcount;
      }
      
      override public function deleteMe() : void
      {
         super.deleteMe();
         manage.splice(this);
         if(_name == "Zombie_6")
         {
            isBoss = false;
         }
      }
   }
}
