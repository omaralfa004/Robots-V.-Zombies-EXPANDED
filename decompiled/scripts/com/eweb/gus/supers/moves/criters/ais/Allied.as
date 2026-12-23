package com.eweb.gus.supers.moves.criters.ais
{
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.datas.Level;
   import com.eweb.gus.supers.moves.criters.AIControl;
   import com.eweb.gus.types.TypeAttack;
   import flash.display.MovieClip;
   import universals.gus.ControlManage;
   
   public class Allied extends AIControl
   {
      
      public static const manage:ControlManage = new ControlManage("updateEvent");
       
      
      private var _gotoMoveOff:Boolean;
      
      public function Allied(param1:MovieClip, param2:String)
      {
         super();
         _view = param1;
         _name = param2;
         addChild(_view);
         manage.push(this);
         _enemyitem = [Enemy];
         _type = "allied";
         _speed *= Data.enemyInfo.getSpeedMul();
         param1.scaleX = param1.scaleY = 0.5;
         init();
         gotoFrame("stand");
      }
      
      override public function init() : void
      {
         super.init();
         _lookfar *= Data.enemyInfo.getAttackLong();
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
         super.beBeaten(param1);
         if(isDead() && !_gotoMoveOff)
         {
            _loc2_ = Level.getEnemyPeopleByName(_name);
            Data.gameInfo.people.add(-_loc2_);
         }
      }
      
      override public function gotoMove() : void
      {
         super.gotoMove();
         _gotoMoveOff = true;
      }
      
      override public function updateEvent() : void
      {
         super.updateEvent();
         if(_pause)
         {
         }
      }
      
      override protected function addSound(param1:String) : void
      {
         if(param1 == "SFX_异能兵攻击")
         {
            param1 += int(Math.random() * 4 + 1);
         }
         super.addSound(param1);
      }
      
      override public function deleteMe() : void
      {
         var _loc1_:Number = NaN;
         super.deleteMe();
         manage.splice(this);
         if(!isDead() && !_gotoMoveOff)
         {
            _loc1_ = Level.getEnemyPeopleByName(_name);
            Data.gameInfo.people.add(-_loc1_);
         }
      }
      
      override protected function standAttack() : Boolean
      {
         var _loc1_:Boolean = false;
         if(_name == "Enemy_5")
         {
            _loc1_ = flyAttack();
            if(_loc1_)
            {
               return _loc1_;
            }
            return super.standAttack();
         }
         return super.standAttack();
      }
      
      private function flyAttack() : Boolean
      {
         var _loc2_:Array = null;
         var _loc1_:Array = getFlyEnemy();
         if(_loc1_)
         {
            var _loc3_:int = 0;
            var _loc4_:* = _attackinfo;
            for each(_loc2_ in _loc4_)
            {
               switch(true)
               {
                  case _loc2_[1] == "creep" && _state.isCreep():
                     if(Math.random() < _loc2_[3])
                     {
                        gotoFrame(_loc2_[0]);
                     }
                     break;
                  case _loc2_[1] == "squat" && _state.isSquat():
                     if(Math.random() < _loc2_[3])
                     {
                        gotoFrame(_loc2_[0]);
                     }
                     break;
                  case _loc2_[1] == "stand" && _state.isStand() && !_state.isSquat() && !_state.isCreep():
                     if(Math.random() < _loc2_[3])
                     {
                        gotoFrame(_loc2_[0]);
                     }
                     break;
                  case _loc2_[1] == "fly" && _state.isFly():
                     if(Math.random() < _loc2_[3])
                     {
                        gotoFrame(_loc2_[0]);
                     }
               }
               _attack_wait = Math.floor(Math.random() * 0.25 * _attack_wait_total);
               return true;
            }
         }
         return false;
      }
      
      private function landAttack() : Boolean
      {
         var _loc2_:Array = null;
         var _loc1_:Array = getLandEnemy();
         if(_loc1_)
         {
            var _loc3_:int = 0;
            var _loc4_:* = _attackinfo;
            for each(_loc2_ in _loc4_)
            {
               switch(true)
               {
                  case _loc2_[1] == "creep" && _state.isCreep():
                     if(Math.random() < _loc2_[3])
                     {
                        gotoFrame(_loc2_[0]);
                     }
                     break;
                  case _loc2_[1] == "squat" && _state.isSquat():
                     if(Math.random() < _loc2_[3])
                     {
                        gotoFrame(_loc2_[0]);
                     }
                     break;
                  case _loc2_[1] == "stand" && _state.isStand() && !_state.isSquat() && !_state.isCreep():
                     if(Math.random() < _loc2_[3] * 0.5)
                     {
                        gotoFrame(_loc2_[0]);
                     }
                     break;
                  case _loc2_[1] == "fly" && _state.isFly():
                     if(Math.random() < _loc2_[3])
                     {
                        gotoFrame(_loc2_[0]);
                     }
               }
               _attack_wait = Math.floor(Math.random() * 0.25 * _attack_wait_total);
               return true;
            }
         }
         return false;
      }
      
      override protected function findEnemyAction(param1:Number = 0, param2:Number = 0) : Array
      {
         if(myX < 10 && _name != "BuildGun_1")
         {
            return null;
         }
         var _loc3_:Array = getFlyEnemy();
         if(_name == "Enemy_5" && Boolean(_loc3_))
         {
            return _loc3_;
         }
         return super.findEnemyAction(param1,param2);
      }
   }
}
